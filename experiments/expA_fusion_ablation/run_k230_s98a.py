"""Run Campaign S98-A (Unified 5-Policy Stage-2 Ablation) on live Canaan K230 (COM9+COM6, VLEN=128, 1T)."""
import base64
import hashlib
import pathlib
import re
import shutil
import sys
import tarfile
import time

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
BLD = HERE / "build"
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)

V2 = R11 / "extensions/20261122-fgcs-s86-component-fuser/v2_univ4q"
sys.path.insert(0, str(V2))
import run_k230_v2 as rk


def main():
    ser_dir = RES / "serial_k230_wire"
    if ser_dir.exists(): shutil.rmtree(ser_dir)
    ser_dir.mkdir(parents=True, exist_ok=True)

    tar_xz = BLD / "s98a_k230_bundle.tar.xz"
    payload_local = BLD / "payload.elf"
    raw = tar_xz.read_bytes()
    exp_tar_sha = hashlib.sha256(raw).hexdigest()
    exp_elf_sha = hashlib.sha256(payload_local.read_bytes()).hexdigest()

    with rk.PowerRequest("K230 S98-A 5-Policy Fuser Ablation"):
        lin, rt = rk.open_k230(ser_dir)
        try:
            boot_id = lin.linux("cat /proc/sys/kernel/random/boot_id", timeout=10).strip().splitlines()[-1].strip()
            lin.linux("mkdir -p /tmp/s98a /sharefs/s98a && (mount | grep -q 'on /sharefs/s98a ' || mount --bind /tmp/s98a /sharefs/s98a)", timeout=15)
            chk = lin.linux("sha256sum /sharefs/s98a/pkg/payload.elf 2>/dev/null || true", timeout=10)
            if exp_elf_sha not in chk:
                b64 = base64.b64encode(raw).decode("ascii")
                print(f"[K230] Uploading {tar_xz.name}: {len(raw):,} B ({len(b64):,} b64 chars)...", flush=True)
                lin.linux("rm -rf /sharefs/s98a/pkg /sharefs/s98a/bundle.b64 /sharefs/s98a/blk.b64 && : > /sharefs/s98a/bundle.b64", timeout=10)
                blk_sz = 65536
                n_blks = (len(b64) + blk_sz - 1) // blk_sz
                t0 = time.time()
                for bi in range(n_blks):
                    blk = b64[bi * blk_sz : (bi + 1) * blk_sz]
                    bsha = hashlib.sha256(blk.encode("ascii")).hexdigest()
                    ok = False
                    for _ in range(3):
                        lin.quiet_capture()
                        lin.write(b"tr -d '\\r\\n' > /sharefs/s98a/blk.b64 <<'__S98AK__'\n")
                        for pos in range(0, len(blk), 512):
                            lin.write((blk[pos : pos + 512] + "\n").encode("ascii"))
                        lin.write(b"__S98AK__\n")
                        time.sleep(0.1)
                        rsha = lin.linux("sha256sum /sharefs/s98a/blk.b64", timeout=15)
                        if bsha in rsha:
                            lin.linux("cat /sharefs/s98a/blk.b64 >> /sharefs/s98a/bundle.b64 && rm -f /sharefs/s98a/blk.b64", timeout=15)
                            ok = True
                            break
                    assert ok, f"K230 upload block {bi+1}/{n_blks} failed"
                    if (bi + 1) % 6 == 0 or bi + 1 == n_blks:
                        done = min((bi + 1) * blk_sz, len(b64))
                        print(f"  [K230] uploaded {done}/{len(b64)} ({100*done/len(b64):.1f}%) in {time.time()-t0:.1f}s", flush=True)
                vtar = lin.linux("base64 -d /sharefs/s98a/bundle.b64 > /sharefs/s98a/b.tar.xz && rm -f /sharefs/s98a/bundle.b64 && sha256sum /sharefs/s98a/b.tar.xz", timeout=45)
                assert exp_tar_sha in vtar
                lin.linux("mkdir -p /sharefs/s98a/pkg && xz -dc /sharefs/s98a/b.tar.xz | tar -xf - -C /sharefs/s98a/pkg && rm -f /sharefs/s98a/b.tar.xz && chmod +x /sharefs/s98a/pkg/payload.elf", timeout=60)

            out_dir = "/sharefs/s98a/out"
            lin.linux(f"rm -rf {out_dir} && mkdir -p {out_dir}", timeout=10)
            cmd = (
                f"/sharefs/s98a/pkg/payload.elf "
                f"/sharefs/s98a/pkg/data/strong.table /sharefs/s98a/pkg/data/novel.table "
                f"/sharefs/s98a/pkg/plan_k230.txt /sharefs/s98a/pkg measure {boot_id} {out_dir}"
            )
            print(f"[K230 {boot_id[:8]}] Launching S98-A on RT-Smart (29 circuits x 5 policies, 1T)...", flush=True)
            rt.quiet_capture()
            rt.write((cmd + "\r\n").encode("ascii"))

            t0 = time.time()
            last_lines = ""
            while True:
                time.sleep(8.0)
                st = lin.linux(
                    f"if [ -f {out_dir}/EXIT ]; then printf '%s=%s\\n' EX IT$(cat {out_dir}/EXIT); "
                    f"elif [ -f {out_dir}/STARTED ]; then echo STARTED_RUNNING; else echo NOT_STARTED; fi; "
                    f"wc -l < {out_dir}/raw.jsonl 2>/dev/null || echo 0; "
                    f"tail -n 1 {out_dir}/raw.jsonl 2>/dev/null || true",
                    timeout=20,
                )
                lines = [l.strip() for l in st.splitlines() if l.strip()]
                el = time.time() - t0
                exit_line = next((l for l in lines if l.startswith("EX=IT")), None)
                wc_line = lines[1] if len(lines) > 1 else "0"
                tail_line = lines[-1] if lines else ""
                if wc_line != last_lines or exit_line:
                    print(f"  [K230 S98-A {el:6.1f}s] {lines[0] if lines else '?'} | lines={wc_line} | {tail_line[:95]}", flush=True)
                    last_lines = wc_line
                if exit_line:
                    exit_rc = int(exit_line.split("EX=IT", 1)[1].strip())
                    break
                if el > 3600:
                    raise TimeoutError("K230 S98-A exceeded 3600s")

            rt.quiet_capture(quiet_seconds=0.5, maximum=3.0)
            rt.write(b"\r\n")
            rt.receive_until(lambda b: rk.MSH_PROMPT.search(b) is not None, 15.0)
            assert exit_rc == 0, f"K230 S98-A failed rc={exit_rc}: " + lin.linux(f"cat {out_dir}/stderr.log 2>/dev/null || true", timeout=10)

            tgz = "/sharefs/s98a/res_s98a_k230.tar.gz"
            sha_out = lin.linux(f"tar -cf - -C {out_dir} . | gzip > {tgz} && base64 {tgz} | tr -d '\\r\\n' > {tgz}.b64 && sha256sum {tgz} && wc -c < {tgz}.b64", timeout=60)
            out_lines = [l.strip() for l in sha_out.splitlines() if l.strip()]
            remote_sha = [l.split()[0] for l in out_lines if tgz in l and len(l.split()[0]) == 64][0]
            b64_total = int(out_lines[-1].split()[0])
            b64_parts = []
            dl_blk = 49152
            for di in range((b64_total + dl_blk - 1) // dl_blk):
                chunk = lin.linux(f"printf '__DL_S__'; dd if={tgz}.b64 bs={dl_blk} skip={di} count=1 2>/dev/null; printf '__DL_E__\\n'", timeout=60)
                m = re.search(r"__DL_S__(.*?)__DL_E__", chunk, re.S)
                assert m
                b64_parts.append(re.sub(r"[^A-Za-z0-9+/=]", "", m.group(1)))
            data = base64.b64decode("".join(b64_parts))
            assert hashlib.sha256(data).hexdigest() == remote_sha
            local_tgz = RES / "k230_s98a_measure.tar.gz"
            local_tgz.write_bytes(data)
            ext_dir = RES / "k230_s98a_measure"
            ext_dir.mkdir(parents=True, exist_ok=True)
            with tarfile.open(local_tgz, "r:gz") as tf:
                tf.extractall(ext_dir)
            print(f"[K230] S98-A COMPLETE! Extracted verified results to {ext_dir}", flush=True)
        finally:
            rt.close()
            lin.close()


if __name__ == "__main__":
    main()

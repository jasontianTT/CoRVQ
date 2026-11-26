"""Run Campaign S98-A (Unified 5-Policy Stage-2 Ablation) on live OrangePi RV2 (COM10, VLEN=256, 1T & 4T)."""
import base64
import hashlib
import pathlib
import re
import shutil
import sys
import tarfile
import time
from serial.tools import list_ports

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
BLD = HERE / "build"
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)

R12_PREFAULT = R11 / "extensions/20260919-shortspan-r12/build/prefault-deployment-a01/prefault.so"
R6_TRANS = R11.parent / "20260916-contribution-r6/transport"
R16_SCRIPTS = R11 / "extensions/20260921-fgcs-evidence-r16/scripts"
sys.path.insert(0, str(R6_TRANS))
sys.path.insert(0, str(R16_SCRIPTS))
import identify_boards
from windows_power_request_a32 import PowerRequest


def main():
    tar_xz = BLD / "s98a_rv2_bundle.tar.xz"
    raw = tar_xz.read_bytes()
    exp_tar_sha = hashlib.sha256(raw).hexdigest()
    exp_elf_sha = hashlib.sha256((BLD / "s98a_rv2.elf").read_bytes()).hexdigest()

    ports = [p for p in list_ports.comports() if (p.vid, p.pid) == (0x1A86, 0x7523)]
    assert len(ports) == 1, f"Expected 1 RV2 CH340 port, found {ports}"
    p = ports[0]
    identify_boards.PORTS[p.device] = p.hwid

    ser_dir = RES / "serial_rv2_wire"
    if ser_dir.exists(): shutil.rmtree(ser_dir)
    ser_dir.mkdir(parents=True, exist_ok=True)

    receipt = {}
    with PowerRequest("RV2 S98-A 5-Policy Fuser Ablation"):
        sess = identify_boards.open_console(p.device, ser_dir, receipt)
        try:
            boot_id = sess.linux("cat /proc/sys/kernel/random/boot_id", timeout=10).strip()
            print(f"[RV2] Connected on {p.device}, boot_id={boot_id}", flush=True)
            sess.linux("mkdir -p /tmp/s98a", timeout=10)
            chk = sess.linux("sha256sum /tmp/s98a/pkg/s98a_rv2.elf 2>/dev/null || true", timeout=10)
            if exp_elf_sha not in chk:
                b64 = base64.b64encode(raw).decode("ascii")
                print(f"[RV2] Uploading {tar_xz.name}: {len(raw):,} B ({len(b64):,} b64 chars)...", flush=True)
                sess.linux("rm -rf /tmp/s98a/pkg /tmp/s98a/bundle.b64 /tmp/s98a/blk.b64 && : > /tmp/s98a/bundle.b64", timeout=10)
                blk_sz = 65536
                n_blks = (len(b64) + blk_sz - 1) // blk_sz
                t0 = time.time()
                for bi in range(n_blks):
                    blk = b64[bi * blk_sz : (bi + 1) * blk_sz]
                    bsha = hashlib.sha256(blk.encode("ascii")).hexdigest()
                    ok = False
                    for _ in range(3):
                        sess.quiet_capture()
                        sess.write(b"tr -d '\\r\\n' > /tmp/s98a/blk.b64 <<'__S98AR__'\n")
                        for pos in range(0, len(blk), 512):
                            sess.write((blk[pos : pos + 512] + "\n").encode("ascii"))
                        sess.write(b"__S98AR__\n")
                        time.sleep(0.08)
                        rsha = sess.linux("sha256sum /tmp/s98a/blk.b64", timeout=15)
                        if bsha in rsha:
                            sess.linux("cat /tmp/s98a/blk.b64 >> /tmp/s98a/bundle.b64 && rm -f /tmp/s98a/blk.b64", timeout=15)
                            ok = True
                            break
                    assert ok, f"RV2 upload block {bi+1}/{n_blks} failed"
                    if (bi + 1) % 6 == 0 or bi + 1 == n_blks:
                        done = min((bi + 1) * blk_sz, len(b64))
                        print(f"  [RV2] uploaded {done}/{len(b64)} ({100*done/len(b64):.1f}%) in {time.time()-t0:.1f}s", flush=True)
                vtar = sess.linux("base64 -d /tmp/s98a/bundle.b64 > /tmp/s98a/b.tar.xz && rm -f /tmp/s98a/bundle.b64 && sha256sum /tmp/s98a/b.tar.xz", timeout=45)
                assert exp_tar_sha in vtar
                sess.linux("mkdir -p /tmp/s98a/pkg && xz -dc /tmp/s98a/b.tar.xz | tar -xf - -C /tmp/s98a/pkg && rm -f /tmp/s98a/b.tar.xz && chmod +x /tmp/s98a/pkg/s98a_rv2.elf", timeout=60)

            pf_bytes = R12_PREFAULT.read_bytes()
            exp_pf_sha = hashlib.sha256(pf_bytes).hexdigest()
            pf_chk = sess.linux("sha256sum /tmp/s98a/prefault.so 2>/dev/null || true", timeout=10)
            if exp_pf_sha not in pf_chk:
                pf_b64 = base64.b64encode(pf_bytes).decode("ascii")
                sess.quiet_capture()
                sess.write(b"tr -d '\\r\\n' > /tmp/s98a/pf.b64 <<'__S98PF__'\n")
                for pos in range(0, len(pf_b64), 512):
                    sess.write((pf_b64[pos : pos + 512] + "\n").encode("ascii"))
                sess.write(b"__S98PF__\n")
                time.sleep(0.1)
                vpf = sess.linux("base64 -d /tmp/s98a/pf.b64 > /tmp/s98a/prefault.so && rm -f /tmp/s98a/pf.b64 && chmod 755 /tmp/s98a/prefault.so && sha256sum /tmp/s98a/prefault.so", timeout=15)
                assert exp_pf_sha in vpf

            sess.linux("ln -f /tmp/s98a/pkg/s98a_rv2.elf /tmp/s98a/pkg/probe.elf", timeout=10)
            out_dir = "/tmp/s98a/out"
            sess.linux(f"rm -rf {out_dir} && mkdir -p {out_dir}", timeout=10)
            launch_cmd = (
                f"( nohup sh -c 'echo STARTED > {out_dir}/STARTED; "
                f"OMP_PROC_BIND=true LD_PRELOAD=/tmp/s98a/prefault.so /tmp/s98a/pkg/probe.elf "
                f"/tmp/s98a/pkg/data/strong.table /tmp/s98a/pkg/data/novel.table "
                f"/tmp/s98a/pkg/plan_rv2.txt /tmp/s98a/pkg measure {boot_id} "
                f"> {out_dir}/raw.jsonl 2> {out_dir}/stderr.log; "
                f"echo $? > {out_dir}/EXIT' </dev/null >/dev/null 2>&1 & )"
            )
            print(f"[RV2 {boot_id[:8]}] Launching S98-A (29 circuits x 5 policies, 1T & 4T)...", flush=True)
            sess.linux(launch_cmd, timeout=15)

            t0 = time.time()
            last_lines = ""
            while True:
                time.sleep(8.0)
                st = sess.linux(
                    f"if [ -f {out_dir}/EXIT ]; then printf '%s=%s\\n' EX IT$(cat {out_dir}/EXIT); "
                    f"elif [ -f {out_dir}/STARTED ]; then echo STARTED_RUNNING; else echo NOT_STARTED; fi; "
                    f"wc -l < {out_dir}/raw.jsonl 2>/dev/null || echo 0; "
                    f"tail -n 1 {out_dir}/raw.jsonl 2>/dev/null || true",
                    timeout=25,
                )
                lines = [l.strip() for l in st.splitlines() if l.strip()]
                el = time.time() - t0
                exit_line = next((l for l in lines if l.startswith("EX=IT")), None)
                wc_line = lines[1] if len(lines) > 1 else "0"
                tail_line = lines[-1] if lines else ""
                if wc_line != last_lines or exit_line:
                    print(f"  [RV2 S98-A {el:6.1f}s] {lines[0] if lines else '?'} | lines={wc_line} | {tail_line[:95]}", flush=True)
                    last_lines = wc_line
                if exit_line:
                    exit_rc = int(exit_line.split("EX=IT", 1)[1].strip())
                    break
                if el > 3600:
                    raise TimeoutError("RV2 S98-A exceeded 3600s")

            assert exit_rc == 0, sess.linux(f"cat {out_dir}/stderr.log 2>/dev/null || true", timeout=15)
            tgz = "/tmp/s98a/res_s98a_rv2.tar.gz"
            sha_out = sess.linux(f"tar -czf {tgz} -C {out_dir} . && base64 -w 0 {tgz} > {tgz}.b64 && sha256sum {tgz} && wc -c < {tgz}.b64", timeout=60)
            out_lines = [l.strip() for l in sha_out.splitlines() if l.strip()]
            remote_sha = [l.split()[0] for l in out_lines if tgz in l and len(l.split()[0]) == 64][0]
            b64_total = int(out_lines[-1].split()[0])
            b64_parts = []
            dl_blk = 49152
            for di in range((b64_total + dl_blk - 1) // dl_blk):
                chunk = sess.linux(f"printf '__DL_S__'; dd if={tgz}.b64 bs={dl_blk} skip={di} count=1 2>/dev/null; printf '__DL_E__\\n'", timeout=60)
                m = re.search(r"__DL_S__(.*?)__DL_E__", chunk, re.S)
                assert m
                b64_parts.append(re.sub(r"[^A-Za-z0-9+/=]", "", m.group(1)))
            data = base64.b64decode("".join(b64_parts))
            assert hashlib.sha256(data).hexdigest() == remote_sha
            local_tgz = RES / "rv2_s98a_measure.tar.gz"
            local_tgz.write_bytes(data)
            ext_dir = RES / "rv2_s98a_measure"
            ext_dir.mkdir(parents=True, exist_ok=True)
            with tarfile.open(local_tgz, "r:gz") as tf:
                tf.extractall(ext_dir)
            print(f"[RV2] S98-A COMPLETE! Extracted verified results to {ext_dir}", flush=True)
        finally:
            sess.close()


if __name__ == "__main__":
    main()

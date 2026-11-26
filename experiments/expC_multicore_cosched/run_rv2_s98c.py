"""Run Campaign S98-C (RV2 8-Core Multi-Job Co-Scheduling: 1x8T, 2x4T, 4x2T, 8x1T) on live OrangePi RV2."""
import base64
import hashlib
import pathlib
import re
import shutil
import sys
import time
from serial.tools import list_ports

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
BLD = HERE / "build"
RES = HERE / "results"
RES.mkdir(parents=True, exist_ok=True)

R6_TRANS = R11.parent / "20260916-contribution-r6/transport"
R16_SCRIPTS = R11 / "extensions/20260921-fgcs-evidence-r16/scripts"
sys.path.insert(0, str(R6_TRANS))
sys.path.insert(0, str(R16_SCRIPTS))
import identify_boards
from windows_power_request_a32 import PowerRequest


def main():
    elf_xz = BLD / "s98c_rv2.elf.xz"
    raw = elf_xz.read_bytes()
    exp_xz_sha = hashlib.sha256(raw).hexdigest()
    exp_elf_sha = hashlib.sha256((BLD / "s98c_rv2.elf").read_bytes()).hexdigest()

    ports = [p for p in list_ports.comports() if (p.vid, p.pid) == (0x1A86, 0x7523)]
    assert len(ports) == 1
    p = ports[0]
    identify_boards.PORTS[p.device] = p.hwid

    ser_dir = RES / "serial_rv2_wire"
    if ser_dir.exists(): shutil.rmtree(ser_dir)
    ser_dir.mkdir(parents=True, exist_ok=True)

    receipt = {}
    with PowerRequest("RV2 S98-C Multi-Job Co-Scheduling"):
        sess = identify_boards.open_console(p.device, ser_dir, receipt)
        try:
            boot_id = sess.linux("cat /proc/sys/kernel/random/boot_id", timeout=10).strip()
            sess.linux("mkdir -p /tmp/s98c", timeout=10)
            chk = sess.linux("sha256sum /tmp/s98c/s98c_rv2.elf 2>/dev/null || true", timeout=10)
            if exp_elf_sha not in chk:
                b64 = base64.b64encode(raw).decode("ascii")
                print(f"[RV2 S98-C] Uploading {elf_xz.name}: {len(raw):,} B...", flush=True)
                sess.linux("rm -f /tmp/s98c/elf.b64 /tmp/s98c/blk.b64 && : > /tmp/s98c/elf.b64", timeout=10)
                blk_sz = 65536
                n_blks = (len(b64) + blk_sz - 1) // blk_sz
                for bi in range(n_blks):
                    blk = b64[bi * blk_sz : (bi + 1) * blk_sz]
                    bsha = hashlib.sha256(blk.encode("ascii")).hexdigest()
                    ok = False
                    for _ in range(3):
                        sess.quiet_capture()
                        sess.write(b"tr -d '\\r\\n' > /tmp/s98c/blk.b64 <<'__S98CR__'\n")
                        for pos in range(0, len(blk), 512):
                            sess.write((blk[pos : pos + 512] + "\n").encode("ascii"))
                        sess.write(b"__S98CR__\n")
                        time.sleep(0.08)
                        rsha = sess.linux("sha256sum /tmp/s98c/blk.b64", timeout=15)
                        if bsha in rsha:
                            sess.linux("cat /tmp/s98c/blk.b64 >> /tmp/s98c/elf.b64 && rm -f /tmp/s98c/blk.b64", timeout=15)
                            ok = True
                            break
                    assert ok, f"RV2 S98-C block {bi+1}/{n_blks} failed"
                vxz = sess.linux("base64 -d /tmp/s98c/elf.b64 > /tmp/s98c/s98c.xz && rm -f /tmp/s98c/elf.b64 && sha256sum /tmp/s98c/s98c.xz", timeout=30)
                assert exp_xz_sha in vxz
                sess.linux("xz -dc /tmp/s98c/s98c.xz > /tmp/s98c/s98c_rv2.elf && rm -f /tmp/s98c/s98c.xz && chmod +x /tmp/s98c/s98c_rv2.elf", timeout=30)

            out_dir = "/tmp/s98c/out"
            sess.linux(f"rm -rf {out_dir} && mkdir -p {out_dir}", timeout=10)
            # Reuses /tmp/s98a/pkg/data (already uploaded and verified!)
            launch_cmd = (
                f"( nohup sh -c 'echo STARTED > {out_dir}/STARTED; "
                f"/tmp/s98c/s98c_rv2.elf /tmp/s98a/pkg/data/strong.table /tmp/s98a/pkg/data/novel.table "
                f"/tmp/s98a/pkg {boot_id} > {out_dir}/raw.jsonl 2> {out_dir}/stderr.log; "
                f"echo $? > {out_dir}/EXIT' </dev/null >/dev/null 2>&1 & )"
            )
            print(f"[RV2 {boot_id[:8]}] Launching S98-C Multi-Job Co-Scheduling (1x8T, 2x4T, 4x2T, 8x1T)...", flush=True)
            sess.linux(launch_cmd, timeout=15)

            t0 = time.time()
            last_lines = ""
            while True:
                time.sleep(5.0)
                st = sess.linux(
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
                    print(f"  [RV2 S98-C {el:6.1f}s] {lines[0] if lines else '?'} | lines={wc_line} | {tail_line[:95]}", flush=True)
                    last_lines = wc_line
                if exit_line:
                    exit_rc = int(exit_line.split("EX=IT", 1)[1].strip())
                    break
                if el > 900:
                    raise TimeoutError("RV2 S98-C exceeded 900s")

            assert exit_rc == 0, sess.linux(f"cat {out_dir}/stderr.log 2>/dev/null || true", timeout=15)
            raw_b64 = sess.linux(f"base64 -w 0 {out_dir}/raw.jsonl", timeout=30)
            raw_bytes = base64.b64decode(re.sub(r"[^A-Za-z0-9+/=]", "", raw_b64))
            (RES / "rv2_s98c_raw.jsonl").write_bytes(raw_bytes)
            print(f"[RV2] S98-C COMPLETE! Saved {len(raw_bytes):,} B to rv2_s98c_raw.jsonl", flush=True)
        finally:
            sess.close()


if __name__ == "__main__":
    main()

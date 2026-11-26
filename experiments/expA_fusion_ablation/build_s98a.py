"""Build and QEMU-verify Campaign S98-A (Unified 5-Policy Stage-2 Ablation + Exact Measured Fidelity) in WSL."""
import hashlib
import json
import pathlib
import shlex
import shutil
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
R16 = R11 / "extensions/20260921-fgcs-evidence-r16"
R15 = R11 / "extensions/20260919-dependency-confirmation-r15"
S84 = R11 / "extensions/20261122-k230-fgcs-s84-fp64-universal-qsim-vlen"
S85 = R11 / "extensions/20261122-rv2-fgcs-s85-vlen256-roofline-cast256"
S86 = R11 / "extensions/20261122-fgcs-s86-component-fuser"
V2 = S86 / "v2_univ4q"
BUN = S86 / "bundle"
BLD = HERE / "build"
RES = HERE / "results"
BLD.mkdir(parents=True, exist_ok=True)
RES.mkdir(parents=True, exist_ok=True)


def run_rsp(cmd, log_path, cwd=R11):
    cmd = list(map(str, cmd))
    rsp = pathlib.Path(log_path).with_suffix(".rsp")
    rsp.write_text("\n".join(shlex.quote(v) for v in cmd[1:]) + "\n")
    with open(log_path, "w") as lf:
        p = subprocess.run([cmd[0], "@" + str(rsp)], cwd=cwd, stdout=lf, stderr=subprocess.STDOUT)
    if p.returncode != 0:
        print(f"FAILED ({p.returncode}), see {log_path}:")
        print(pathlib.Path(log_path).read_text()[-2500:])
        sys.exit(p.returncode)


def make_plans():
    """Create unified 29-circuit plans for RV2 (1T,4T), K230 (1T), and QEMU verify (n<=14)."""
    src_lines = (BUN / "plan_rv2_fp32.txt").read_text().splitlines()
    cases = []
    for ln in src_lines[1:]:
        if ln.startswith("CASE "):
            parts = ln.split()
            cases.append((parts[1], int(parts[2]), parts[3]))
    assert len(cases) == 29

    def write_plan(path, threads_tok, subset, blocks, warmups, target_ms):
        out = [f"S98A_FP32 {threads_tok} {len(subset)} {blocks} {warmups} {target_ms}"]
        for cid, n, rel in subset:
            out.append(f"CASE {cid} {n} {rel}")
        path.write_text("\n".join(out) + "\n")

    write_plan(BLD / "plan_rv2.txt", "1,4", cases, blocks=6, warmups=2, target_ms=10)
    write_plan(BLD / "plan_k230.txt", "1", cases, blocks=6, warmups=1, target_ms=5)
    qemu_cases = [c for c in cases if c[1] <= 14]
    write_plan(BLD / "plan_qemu.txt", "1", qemu_cases, blocks=2, warmups=1, target_ms=0)
    print(f"Created plans: RV2(29 cases, 1T&4T), K230(29 cases, 1T), QEMU({len(qemu_cases)} cases)")


def main():
    make_plans()
    rv2 = json.loads((R11 / "build/rv2-p09/RESULT.json").read_text())
    k230 = json.loads((R11 / "build/k230-p09/RESULT.json").read_text())

    asm_names = ["s84_exact_fp32", "s84_exact_fp64", "s84_univ_fp32", "s84_univ_fp64", "s84_dense_fp64"]
    rv2_asm_objs = [S85 / "build" / f"{nm}.o" for nm in asm_names] + [V2 / "build/rv2_s86_univ4q_fp32.o", V2 / "build/rv2_s86_univ4q_fp64.o"]
    k230_asm_objs = [S84 / "build" / f"{nm}.o" for nm in asm_names] + [V2 / "build/k230_s86_univ4q_fp32.o", V2 / "build/k230_s86_univ4q_fp64.o"]

    rv2_includes = [f"-I{V2 / 'generated'}", f"-I{S84 / 'generated'}", f"-I{S84 / 'src'}", f"-I{V2}", f"-I{R16 / 'src'}", f"-I{R15 / 'src'}", f"-I{HERE}"]
    rv2_flags = [v.replace("-IBUILD_OUTPUT", f"-I{R11 / 'build/rv2-p09'}") for v in rv2["flags"]] + ["-ffp-contract=fast"]
    rv2_base = rv2_asm_objs + [pathlib.Path(p) for p in rv2["parent_objects"]] + [R11 / "build/rv2-p09" / p for p in ["candidates.o", "full_cast.o", "clang_cast.o"]]

    rv2_unstripped = BLD / "s98a_rv2_unstripped.elf"
    rv2_elf = BLD / "s98a_rv2.elf"
    print("Linking s98a_rv2.elf...", flush=True)
    run_rsp([rv2["compiler"], *rv2_flags, *rv2_includes, *rv2["linkage"], HERE / "s98a_fuser5_bench.cc", *rv2_base, "-o", rv2_unstripped], BLD / "link_rv2.log")
    subprocess.run(["riscv64-linux-gnu-strip", "--strip-all", "-o", str(rv2_elf), str(rv2_unstripped)], check=True)

    k230_includes = [f"-I{V2 / 'generated'}", f"-I{S84 / 'generated'}", f"-I{S84 / 'src'}", f"-I{V2}", f"-I{R16 / 'src'}", f"-I{R15 / 'src'}", f"-I{R11.parent / '20260917-contribution-r10/k230'}", f"-I{HERE}"]
    k230_base = k230_asm_objs + [pathlib.Path(p) for p in k230["parent_objects"]] + [R11 / "build/k230-p09" / p for p in ["candidates.o", "full_cast.o", "clang_cast.o"]]

    k230_unstripped = BLD / "s98a_k230_unstripped.elf"
    k230_elf = BLD / "payload.elf"
    print("Linking K230 s98a payload.elf...", flush=True)
    run_rsp([k230["compiler"], *k230["flags"], *k230_includes, *k230["linkage"], HERE / "s98a_k230_main.cc", *k230_base, "-Wl,--start-group", "-lm", "-lrtthread", "-Wl,--end-group", "-o", k230_unstripped], BLD / "link_k230.log")
    strip_musl = pathlib.Path(k230["compiler"]).parent / "riscv64-unknown-linux-musl-strip"
    subprocess.run([str(strip_musl), "--strip-all", "-o", str(k230_elf), str(k230_unstripped)], check=True)

    # QEMU VLEN=256 verification on all n<=14 circuits (all 5 policies + exact fidelity!)
    cmd = [
        "qemu-riscv64", "-L", "/usr/riscv64-linux-gnu",
        "-cpu", "rv64,v=true,vlen=256,elen=64,vext_spec=v1.0",
        str(rv2_elf), str(S85 / "bundle/data/strong.table"), str(S85 / "bundle/data/novel.table"),
        str(BLD / "plan_qemu.txt"), str(BUN), "verify", "QEMU_S98A",
    ]
    print("Running QEMU VLEN=256 verification (13 circuits x 5 policies)...", flush=True)
    res = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if res.returncode != 0:
        print(f"QEMU FAILED ({res.returncode}):\n{res.stderr}\n{res.stdout[-2000:]}")
        sys.exit(res.returncode)
    (RES / "qemu_vlen256_verify.jsonl").write_text(res.stdout)
    adms = [json.loads(l) for l in res.stdout.splitlines() if '"s98a-admission"' in l]
    metas = [json.loads(l) for l in res.stdout.splitlines() if '"s98a-policy-meta"' in l]
    assert all(a["correct"] for a in adms)
    k4_metas = [m for m in metas if m["policy"] == "f4_k4"]
    assert all(m["h4_fallback"] == 0 for m in k4_metas)
    max_infid64 = max(a["infidelity_f64"] for a in adms if a["have_ref64"])
    print(f"  PASS QEMU S98-A: {len(adms)} admissions (100% pass!), max_abs_f32={max(a['max_abs_f32'] for a in adms):.3e}, max_infid_f64={max_infid64:.3e}", flush=True)

    # Package RV2 and K230 bundles cleanly
    for brd, elf_p, plan_p, out_tar in [
        ("rv2", rv2_elf, BLD / "plan_rv2.txt", BLD / "s98a_rv2_bundle.tar.xz"),
        ("k230", k230_elf, BLD / "plan_k230.txt", BLD / "s98a_k230_bundle.tar.xz"),
    ]:
        stage = BLD / f"stage_{brd}"
        if stage.exists(): shutil.rmtree(stage)
        stage.mkdir(parents=True)
        shutil.copytree(BUN / "data", stage / "data")
        if brd == "rv2":
            shutil.copy2(S85 / "bundle/data/strong.table", stage / "data/strong.table")
            shutil.copy2(S85 / "bundle/data/novel.table", stage / "data/novel.table")
        shutil.copy2(elf_p, stage / elf_p.name)
        shutil.copy2(plan_p, stage / plan_p.name)
        subprocess.run(f"tar -cf - -C {shlex.quote(str(stage))} . | xz -T0 -6 > {shlex.quote(str(out_tar))}", shell=True, check=True)
        print(f"  Packaged {out_tar.name}: {out_tar.stat().st_size:,} B", flush=True)

    summary = {
        "rv2_elf_sha256": hashlib.sha256(rv2_elf.read_bytes()).hexdigest(),
        "k230_elf_sha256": hashlib.sha256(k230_elf.read_bytes()).hexdigest(),
        "qemu_admissions": len(adms),
        "qemu_max_abs_f32": max(a["max_abs_f32"] for a in adms),
        "qemu_max_infidelity_f64": max_infid64,
    }
    (BLD / "BUILD_S98A_SUMMARY.json").write_text(json.dumps(summary, indent=2) + "\n")
    print("S98-A BUILD & QEMU VERIFY COMPLETE!")


if __name__ == "__main__":
    main()

"""Build Campaign S98-C (RV2 8-core Multi-Job Co-Scheduling Throughput) binary in WSL."""
import hashlib
import json
import pathlib
import shlex
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
R15 = R11 / "extensions/20260919-dependency-confirmation-r15"
R16 = R11 / "extensions/20260921-fgcs-evidence-r16"
S84 = R11 / "extensions/20261122-k230-fgcs-s84-fp64-universal-qsim-vlen"
S85 = R11 / "extensions/20261122-rv2-fgcs-s85-vlen256-roofline-cast256"
BLD = HERE / "build"
RES = HERE / "results"
BLD.mkdir(parents=True, exist_ok=True)
RES.mkdir(parents=True, exist_ok=True)


def main():
    rv2 = json.loads((R11 / "build/rv2-p09/RESULT.json").read_text())
    asm_names = ["s84_exact_fp32", "s84_exact_fp64", "s84_univ_fp32", "s84_univ_fp64", "s84_dense_fp64"]
    rv2_asm = [S85 / "build" / f"{nm}.o" for nm in asm_names]
    rv2_inc = [f"-I{S84 / 'generated'}", f"-I{S84 / 'src'}", f"-I{R16 / 'src'}", f"-I{R15 / 'src'}", f"-I{HERE}"]
    rv2_flags = [v.replace("-IBUILD_OUTPUT", f"-I{R11 / 'build/rv2-p09'}") for v in rv2["flags"]] + ["-ffp-contract=fast"]
    rv2_base = rv2_asm + [pathlib.Path(p) for p in rv2["parent_objects"]] + [R11 / "build/rv2-p09" / p for p in ["candidates.o", "full_cast.o", "clang_cast.o"]]

    cmd = [rv2["compiler"], *rv2_flags, *rv2_inc, *rv2["linkage"], str(HERE / "s98c_multijob_bench.cc"), *map(str, rv2_base), "-lpthread", "-o", str(BLD / "s98c_rv2_unstripped.elf")]
    rsp = BLD / "link_s98c.rsp"
    rsp.write_text("\n".join(shlex.quote(str(v)) for v in cmd[1:]) + "\n")
    with open(BLD / "link_s98c.log", "w") as lf:
        p = subprocess.run([cmd[0], "@" + str(rsp)], cwd=R11, stdout=lf, stderr=subprocess.STDOUT)
    if p.returncode != 0:
        print(pathlib.Path(BLD / "link_s98c.log").read_text()[-2500:])
        sys.exit(p.returncode)
    elf = BLD / "s98c_rv2.elf"
    subprocess.run(["riscv64-linux-gnu-strip", "--strip-all", "-o", str(elf), str(BLD / "s98c_rv2_unstripped.elf")], check=True)
    elf_xz = BLD / "s98c_rv2.elf.xz"
    subprocess.run(f"xz -c -6 {shlex.quote(str(elf))} > {shlex.quote(str(elf_xz))}", shell=True, check=True)
    print(f"Built S98-C RV2 multi-job ELF: {elf.stat().st_size:,} B (xz: {elf_xz.stat().st_size:,} B, sha={hashlib.sha256(elf.read_bytes()).hexdigest()[:12]})")


if __name__ == "__main__":
    main()

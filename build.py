"""Generate the frozen kernels, run the host guard test or cross-build Linux verification binaries."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import struct
import sys

ROOT = Path(__file__).resolve().parent
BUILD = ROOT / "build"
GEN = BUILD / "generated"
BUNDLE = BUILD / "bundle"


def run(*args, **kwargs):
    subprocess.run([str(a) for a in args], cwd=ROOT, check=True, **kwargs)


def generate():
    for script in ("generate_exact137_and_univ3q_21p.py", "generate_univ4q_64p.py"):
        run(sys.executable, "-E", "-B", ROOT / "kernels" / script, stdout=subprocess.DEVNULL)
    for line in (ROOT / "kernels/archives.sha256").read_text().splitlines():
        expected, name = line.split()
        if hashlib.sha256((ROOT / name).read_bytes()).hexdigest() != expected:
            raise ValueError(f"CAST archive differs from the original build: {name}")
    for line in (ROOT / "kernels/generated.sha256").read_text().splitlines():
        expected, name = line.split()
        content = (BUILD / name).read_bytes().replace(b"\r\n", b"\n")
        if hashlib.sha256(content).hexdigest() != expected:
            raise ValueError(f"Generated file differs from the original build: {name}")
    for source in sorted((ROOT / "benchmarks/fusion").rglob("*")):
        if source.suffix in (".s83prog", ".s85prog", ".qsim"):
            dest = BUNDLE / "data" / source.relative_to(ROOT / "benchmarks/fusion")
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source, dest)
    for source in (ROOT / "benchmarks/dynamic_sweeps").iterdir():
        if source.suffix in (".tpl", ".txt"):
            shutil.copyfile(source, BUNDLE / "data" / source.name)
    for directory in (BUNDLE, *(ROOT / "benchmarks/fusion").glob("s*")):
        for plan in directory.glob("plan*.txt"):
            for line in plan.read_text().splitlines():
                for item in line.split():
                    if item.startswith("data/") and not (BUNDLE / item).is_file():
                        raise FileNotFoundError(f"{plan.name}: {item}")
    print("Regenerated the 137 exact classes, 21 three-qubit partitions and 64 four-qubit partitions.", flush=True)


def host(cxx):
    exe = BUILD / ("guard.exe" if os.name == "nt" else "guard")
    run(*cxx, "-std=c++17", "-O2", "-Ithird_party/qsim/lib",
        "correctness/test_guard_adversarial_9cases.cc", "-o", exe)
    output = BUILD / "host_support.json"
    run(exe, "benchmarks/dynamic_sweeps", output)
    data = json.loads(output.read_text())
    rv64 = json.loads((ROOT / "correctness/b2_100step_rv64_support.json").read_text())
    for workload, ops in (("hubbard_fsim_n16", 61), ("maxcut_qaoa_n16", 53)):
        result = data[workload]
        checks = ("fnv_vs_exact_diffs", "perm_diffs", "pmat_bitwise_diffs")
        if result["total_op_evals"] != 100 * ops or any(result[k] for k in checks):
            raise ValueError(f"Guard mismatch in {workload}")
        values = result["max_abs_by_op"]
        recorded = rv64[workload]["max_abs_by_op"]
        if len(values) != ops or list(map(len, values)) != list(map(len, recorded)):
            raise ValueError(f"Unexpected matrix shapes in {workload}")
        delta = max(abs(x-y) for a, b in zip(values, recorded) for x, y in zip(a, b))
        print(f"{workload}: maximum difference between host and RV64 coefficient bounds {delta:.3g}")


def cross(zig):
    out = BUILD / "rv64"
    out.mkdir(exist_ok=True)
    cc = [zig, "c++", "-target", "riscv64-linux-musl", "-mcpu=baseline+v"]
    flags = ["-std=c++17", "-O2", "-DR10_K230=1", "-DPT_SEGQ_HAVE_RVV_ASM=1",
             "-Isrc/core", "-Isrc/generated", "-Ithird_party/qsim/lib",
             "-Ibuild/generated", "-Isrc/fp64_univ3q",
             "-Iexperiments/expB_dynamic_sweeps/generated/w128"]

    def compile_ir(src):
        obj = out / (src.stem + ".o")
        run(zig, "cc", *cc[2:], "-O3", "-Wno-override-module", "-mrvv-vector-bits=128",
            "-c", src, "-o", obj)
        return obj

    def compile_one(src):
        obj = out / (src.stem + ".o")
        print("Compiling", src.name, flush=True)
        if src.suffix == ".S":
            # Zig 0.13 does not forward all CPU features to the assembler.
            asm = out / src.name
            asm.write_text(".option arch, +v\n" + src.read_text(encoding="utf-8"),
                           encoding="utf-8", newline="\n")
            src = asm
        run(*cc, *(flags if src.suffix == ".cc" else []), "-c", src, "-o", obj)
        return obj

    # Both dispatch families are required at link time. The verification build
    # uses the same compiler for both and is unsuitable for compiler comparisons.
    source = ROOT / "src/generated/full_cast.cc"
    renamed = out / "clang_cast.cc"
    renamed.write_text(source.read_text().replace("pt_r11_fullcast_", "pt_r11_clangcast_")
                       .replace('"full_cast.h"', '"full_cast_clang.h"'), encoding="utf-8")
    shared = [ROOT / "src/generated/controls.cc", source, renamed,
              ROOT / "src/fp64_univ3q/qsim_baselines.cc"]
    for directory in ("src/core", "src/generated", "build/generated"):
        shared.extend(sorted((ROOT / directory).glob("*.S")))
    objs = [compile_one(p) for p in shared]
    for name, path in (("s84", "src/fp64_univ3q/s84_bench.cc"),
                       ("s83", "experiments/s83_k230/s83_bench.cc"),
                       ("s86", "src/fuser4q/s86_v2_bench.cc"),
                       ("s98b", "experiments/expB_dynamic_sweeps/s98b_dynamic_bench.cc"),
                       ("s98a", "experiments/expA_fusion_ablation/s98a_fuser5_bench.cc")):
        bench = compile_one(ROOT / path)
        extra = []
        link_objs = objs
        if name == "s83":
            src = ROOT / "experiments/s83_k230"
            link_objs = [o for o in objs if not o.name.startswith(("s84_", "s86_"))]
            extra = [out / "s84_exact_fp32.o", src / "libcast_s83.a"]
        if name == "s98b":
            modules = sorted((ROOT / "experiments/expB_dynamic_sweeps/generated").glob("ir_*_w128/*.ll"))
            if len(modules) != 228:
                raise ValueError("Expected 114 constant and 114 runtime CAST modules")
            with ThreadPoolExecutor(max_workers=4) as pool:
                extra = list(pool.map(compile_ir, modules))
        # Use relative paths so the Windows command line fits the 228 IR objects.
        inputs = [p.relative_to(ROOT) for p in [bench, *link_objs, *extra]]
        run(*cc, "-static", "-O2", *inputs, "-o", out / name)
        with (out / name).open("rb") as stream:
            header = stream.read(64)
        if (header[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<HH", header, 16) != (2, 243)
                or struct.unpack_from("<I", header, 48)[0] & 6 != 4):
            raise ValueError(f"{name}: expected a little-endian RISC-V LP64D executable")
        print(f"Linked build/rv64/{name}", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", action="store_true", help="compile and run the C++17 guard test")
    parser.add_argument("--rvv", action="store_true", help="cross-compile RV64GCV verification binaries with Zig")
    parser.add_argument("--zig", help="path to the Zig executable")
    args = parser.parse_args()
    zig = shutil.which(args.zig or "zig")
    if not args.zig:
        package = importlib.util.find_spec("ziglang")
        if package and package.origin:
            zig = shutil.which(str(Path(package.origin).parent / ("zig.exe" if os.name == "nt" else "zig"))) or zig
    if (args.rvv or args.zig) and not zig:
        parser.error("Install Zig 0.13.0 or pass --zig PATH")
    generate()
    if args.host:
        host([str(Path(zig).resolve()), "c++"] if zig else [os.environ.get("CXX", "c++")])
    if args.rvv:
        cross(str(Path(zig).resolve()))


if __name__ == "__main__":
    main()

"""Prepare, export genuine upstream CAST c53ac13 runtime & const IR, time host LLVM -O3 compilation,
build RV2 (256-bit) & K230 (128-bit) binaries, and QEMU-verify Campaign S98-B (100-step dynamic sweep)."""
import concurrent.futures as cf
import hashlib
import json
import math
import os
import pathlib
import random
import shlex
import shutil
import subprocess
import sys
import tempfile
import time

HERE = pathlib.Path(__file__).resolve().parent
R11 = HERE.parents[2]
R12 = R11 / "extensions/20260919-shortspan-r12"
R15 = R11 / "extensions/20260919-dependency-confirmation-r15"
R16 = R11 / "extensions/20260921-fgcs-evidence-r16"
S84 = R11 / "extensions/20261122-k230-fgcs-s84-fp64-universal-qsim-vlen"
S85 = R11 / "extensions/20261122-rv2-fgcs-s85-vlen256-roofline-cast256"
S86 = R11 / "extensions/20261122-fgcs-s86-component-fuser"
CAST_SRC = R12 / "sources/cast_simulator-c53ac13f553d696d1d46eca4ea7f4809f183ccfb"
LLVM_DEV = R12 / "toolchains/llvm19dev/root/usr/lib/llvm-19"
CLANG_BIN = R11 / "toolchains/clang19/root/usr/lib/llvm-19/bin/clang++"
CLANG_LIB = R11 / "toolchains/clang19/root/usr/lib/x86_64-linux-gnu"
EXP_OBJS = R12 / "build/exporter-a01"

BLD = HERE / "build"
GEN = HERE / "generated"
DATA = HERE / "data"
RES = HERE / "results"
for d in (BLD, GEN, DATA, RES):
    d.mkdir(parents=True, exist_ok=True)


def run_rsp(cmd, log_path, cwd=R11, env=None):
    cmd = list(map(str, cmd))
    rsp = pathlib.Path(log_path).with_suffix(".rsp")
    rsp.write_text("\n".join(shlex.quote(v) for v in cmd[1:]) + "\n")
    with open(log_path, "w") as lf:
        p = subprocess.run([cmd[0], "@" + str(rsp)], cwd=cwd, stdout=lf, stderr=subprocess.STDOUT, env=env)
    if p.returncode != 0:
        print(f"FAILED ({p.returncode}), see {log_path}:")
        print(pathlib.Path(log_path).read_text()[-2500:])
        sys.exit(p.returncode)


def generate_templates_and_params():
    """Copy fixed-topology 16Q Hubbard fSim & QAOA templates and emit 100 deterministic parameter sets
    (90 continuous variational points + 10 explicit structural-boundary points!)."""
    hub_src = S86 / "bundle/data/unseen/unseen_fsim_hubbard_n16/input.qsim"
    qaoa_src = S86 / "bundle/data/fresh/random_3_regular_maxcut_qaoa_p4-n16-s202609210101/input.qsim"
    shutil.copy2(hub_src, DATA / "hubbard_n16.tpl")
    shutil.copy2(qaoa_src, DATA / "qaoa_n16.tpl")

    rng = random.Random(20261126)
    # Hubbard params: [fs_th_scale, fs_ph_scale, rz_scale, cp_scale, rxy_phi_scale, rxy_th_scale, override_th, override_ph]
    hub_params = []
    # Step 0: generic non-degenerate continuous point (used to export sparse runtime CAST template!)
    hub_params.append((0, [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, -1.0, -1.0]))
    for s in range(1, 90):
        t = s / 89.0
        hub_params.append((0, [
            0.55 + 0.75 * math.sin(2.1 * t + 0.3) ** 2 + 0.08 * rng.random(),
            0.50 + 0.80 * math.cos(1.7 * t + 0.2) ** 2 + 0.08 * rng.random(),
            0.40 + 0.90 * t + 0.05 * rng.random(),
            0.45 + 0.85 * (1.0 - t) + 0.05 * rng.random(),
            0.60 + 0.60 * math.sin(3.3 * t) ** 2 + 0.05 * rng.random(),
            0.60 + 0.60 * math.cos(2.7 * t) ** 2 + 0.05 * rng.random(),
            -1.0, -1.0,
        ]))
    # 10 structural boundary steps (flipping exact-zero support graph & scalar categories!)
    pi = math.pi
    hub_boundaries = [
        [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.0, -1.0],        # fs theta = 0 (collapses k=3 -> k=1 diagonal!)
        [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, pi / 2, -1.0],     # fs theta = pi/2 (exact swap coupling!)
        [1.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0],         # fs=I, rz=0, cp=0
        [1.0, 1.0, 0.0, 1.0, 0.0, 0.0, 0.0, -1.0],        # rxy=I, rz=0, fs theta=0
        [1.0, 1.0, 1.0, 0.0, 0.0, 0.0, pi / 2, 0.0],      # rxy=I, cp=0, fs=(pi/2, 0)
        [1.0, 1.0, 0.0, 0.0, 1.0, 1.0, pi, 0.0],          # fs=(pi, 0) exact -1 diagonal!
        [0.83, 1.12, 0.0, 0.0, 0.0, 0.0, -1.0, 0.0],      # rxy=I, rz=0, cp=0, phi=0
        [1.0, 1.0, 1.0, 1.0, 0.0, 0.0, 0.0, pi],          # rxy=I, fs=(0, pi) exact CZ!
        [1.0, 1.0, 0.0, 1.0, 1.0, 1.0, pi / 2, pi],       # rz=0, fs=(pi/2, pi)
        [1.0, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],         # complete identity collapse (all k=1 exact!)
    ]
    for b in hub_boundaries:
        hub_params.append((1, b))

    # QAOA params: [gamma0..3, beta0..3]
    qaoa_params = []
    qaoa_params.append((0, [-0.17, -0.31, -0.43, -0.59, 0.37, 0.53, 0.71, 0.89]))
    for s in range(1, 90):
        t = s / 89.0
        qaoa_params.append((0, [
            -(0.15 + 0.95 * ((t + 0.13 * l) % 1.0) + 0.04 * rng.random()) for l in range(4)
        ] + [
            0.20 + 1.05 * ((t + 0.21 * l) % 1.0) + 0.04 * rng.random() for l in range(4)
        ]))
    qaoa_boundaries = [
        [0.0, -0.31, -0.43, -0.59, 0.37, 0.53, 0.71, 0.89],   # gamma0 = 0
        [0.0, 0.0, 0.0, 0.0, 0.37, 0.53, 0.71, 0.89],         # all gamma = 0 (all ZZ = I!)
        [-0.17, -0.31, -0.43, -0.59, 0.0, 0.53, 0.71, 0.89],  # beta0 = 0 (rx = I!)
        [-0.17, -0.31, -0.43, -0.59, 0.0, 0.0, 0.0, 0.0],     # all beta = 0 (pure diagonal!)
        [-0.17, -0.31, -0.43, -0.59, pi, 0.53, 0.71, 0.89],   # beta0 = pi (exact Pauli-X!)
        [-0.17, -0.31, -0.43, -0.59, pi, pi, pi, pi],         # all beta = pi (exact Pauli-X!)
        [pi, pi, pi, pi, 0.37, 0.53, 0.71, 0.89],             # all gamma = pi (exact ±1!)
        [-0.17, -0.31, -0.43, -0.59, pi / 2, pi / 2, 0.71, 0.89],
        [0.0, 0.0, pi, pi, 0.0, pi, 0.0, pi],
        [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],             # total collapse
    ]
    for b in qaoa_boundaries:
        qaoa_params.append((1, b))

    for fn, plist in [("hubbard_params.txt", hub_params), ("qaoa_params.txt", qaoa_params)]:
        lines = [str(len(plist))]
        for fl, arr in plist:
            lines.append(f"{fl} " + " ".join(f"{v:.15g}" for v in arr))
        (DATA / fn).write_text("\n".join(lines) + "\n")
    return hub_params, qaoa_params


def instantiate_qsim_text(tpl_path, pvec, is_hubbard):
    lines = tpl_path.read_text().splitlines()
    out = [lines[0]]
    qaoa_layer = 0
    seen_rx = False
    for ln in lines[1:]:
        if not ln.strip():
            continue
        p = ln.split()
        t, kind = p[0], p[1]
        if kind in ("h", "cx", "cz"):
            out.append(ln)
        elif kind == "rx":
            seen_rx = True
            ang = float(p[3]) if is_hubbard else pvec[4 + (qaoa_layer % 4)]
            out.append(f"{t} rx {p[2]} {ang:.15g}")
        elif kind == "rz":
            if seen_rx:
                qaoa_layer += 1
                seen_rx = False
            ang = (float(p[3]) * pvec[2]) if is_hubbard else pvec[qaoa_layer % 4]
            out.append(f"{t} rz {p[2]} {ang:.15g}")
        elif kind == "cp":
            ang = float(p[4]) * pvec[3]
            out.append(f"{t} cp {p[2]} {p[3]} {ang:.15g}")
        elif kind == "rxy":
            a = float(p[3]) * pvec[4]
            b = float(p[4]) * pvec[5]
            out.append(f"{t} rxy {p[2]} {a:.15g} {b:.15g}")
        elif kind == "fs":
            th = pvec[6] if pvec[6] >= 0.0 else float(p[4]) * pvec[0]
            ph = pvec[7] if pvec[7] >= 0.0 else float(p[5]) * pvec[1]
            out.append(f"{t} fs {p[2]} {p[3]} {th:.15g} {ph:.15g}")
    return "\n".join(out) + "\n"


def build_host_tools():
    env = {**os.environ, "LD_LIBRARY_PATH": str(CLANG_LIB)}
    # 1. Build host qsim F=3 fuser helper
    fuse_bin = BLD / "fuse_s98b_host"
    if not fuse_bin.exists():
        print("Building host fuse_s98b_host...", flush=True)
        subprocess.run([
            "g++", "-std=c++17", "-O2",
            f"-I{R11 / 'baseline/qsim/lib'}",
            str(HERE / "fuse_s98b_host.cc"), "-o", str(fuse_bin),
        ], check=True)
    # 2. Build upstream CAST c53ac13 exporter linking prebuilt R12 exporter-a01 objects!
    exp_bin = BLD / "export_s98b_cast"
    if not exp_bin.exists():
        print("Building host export_s98b_cast (linking unmodified CAST c53ac13 objects)...", flush=True)
        exp_o = BLD / "export_s98b_cast.o"
        subprocess.run([
            "g++", "-std=c++20", "-O1", "-ffunction-sections", "-fdata-sections",
            "-DCMAKE_CAST_NUM_THREADS=1",
            f"-I{CAST_SRC / 'include'}", f"-I{LLVM_DEV / 'include'}",
            "-c", str(HERE / "export_s98b_cast.cc"), "-o", str(exp_o),
        ], env=env, check=True)
        objs = [str(p) for p in sorted(EXP_OBJS.glob("*.o")) if p.name != "export_cast.cc.o"]
        subprocess.run([
            "g++", "-Wl,--gc-sections", *objs, str(exp_o),
            str(CLANG_LIB / "libLLVM.so.19.1"), "-lpthread", "-ldl", "-o", str(exp_bin),
        ], env=env, check=True)
    return fuse_bin, exp_bin, env


def compile_ll_batch(ll_paths, out_dir, vlen, env):
    flags = [
        "--target=riscv64-linux-gnu", "-O3", "-fno-lto", "-march=rv64gcv", "-mabi=lp64d",
        f"-mrvv-vector-bits={vlen}",
        "-mllvm", f"-riscv-v-vector-bits-min={vlen}",
        "-mllvm", f"-riscv-v-vector-bits-max={vlen}",
        "-ffp-contract=fast",
    ]
    out_dir.mkdir(parents=True, exist_ok=True)
    tasks = [(ll, out_dir / (ll.stem + ".o")) for ll in ll_paths]

    def one(arg):
        ll, obj = arg
        t0 = time.perf_counter()
        subprocess.run([str(CLANG_BIN), *flags, "-c", str(ll), "-o", str(obj)], env=env, check=True)
        return (time.perf_counter() - t0) * 1000.0, obj

    # Warmup clang binary once
    t_w0 = time.perf_counter()
    with cf.ThreadPoolExecutor(max_workers=8) as pool:
        res = list(pool.map(one, tasks))
    wall_8c_ms = (time.perf_counter() - t_w0) * 1000.0
    sum_1c_ms = sum(r[0] for r in res)
    objs = [r[1] for r in res]
    sz_out = subprocess.check_output(["riscv64-linux-gnu-size", *[str(o) for o in objs]], text=True)
    text_bytes = sum(int(ln.split()[0]) for ln in sz_out.strip().splitlines()[1:])
    return objs, wall_8c_ms, sum_1c_ms, text_bytes


def main():
    link_only = ("--link-only" in sys.argv)
    if link_only:
        rep = json.loads((RES / "S98B_HOST_COMPILE.json").read_text())
        op_counts = {
            "hub": rep["workloads"]["hubbard_fsim_n16"]["w256"]["ops"],
            "qaoa": rep["workloads"]["maxcut_qaoa_n16"]["w256"]["ops"],
        }
        objs_by_vlen = {256: [], 128: []}
        for vlen in (256, 128):
            for tag in ("hub", "qaoa"):
                n_ops = op_counts[tag]
                objs_by_vlen[vlen].extend([BLD / f"obj_{tag}_rt_w{vlen}" / f"s98b_{tag}_rt_op{i}_w{vlen}.o" for i in range(n_ops)])
                objs_by_vlen[vlen].extend([BLD / f"obj_{tag}_c0_w{vlen}" / f"s98b_{tag}_c0_op{i}_w{vlen}.o" for i in range(n_ops)])
    else:
        hub_params, qaoa_params = generate_templates_and_params()
        fuse_bin, exp_bin, env = build_host_tools()

        workloads = [
            ("hub", "hubbard_fsim_n16", DATA / "hubbard_n16.tpl", hub_params, True),
            ("qaoa", "maxcut_qaoa_n16", DATA / "qaoa_n16.tpl", qaoa_params, False),
        ]

        compile_report = {"compiler": "Clang/LLVM 19.1.1 -O3 (unmodified CAST c53ac13 IR)", "workloads": {}}
        op_counts = {}
        objs_by_vlen = {256: [], 128: []}

        for tag, wname, tpl_p, plist, is_hub in workloads:
            compile_report["workloads"][wname] = {}
            qsim0 = BLD / f"{tag}_step0.qsim"
            qsim0.write_text(instantiate_qsim_text(tpl_p, plist[0][1], is_hub))
            ops0 = BLD / f"{tag}_step0_ops.txt"
            out_f = subprocess.check_output([str(fuse_bin), str(qsim0), f"s98b_{tag}_rt", str(ops0)], text=True)
            print(" ", out_f.strip(), flush=True)
            n_ops = len(ops0.read_text().strip().splitlines())
            op_counts[tag] = n_ops

            ops0_c = BLD / f"{tag}_step0_const_ops.txt"
            subprocess.check_output([str(fuse_bin), str(qsim0), f"s98b_{tag}_c0", str(ops0_c)], text=True)

            b1_sample_steps = [0, 25, 50, 75, 90]
            b1_ops_files = []
            for ss in b1_sample_steps:
                qs_s = BLD / f"{tag}_b1_step{ss}.qsim"
                qs_s.write_text(instantiate_qsim_text(tpl_p, plist[ss][1], is_hub))
                op_s = BLD / f"{tag}_b1_step{ss}_ops.txt"
                subprocess.check_output([str(fuse_bin), str(qs_s), f"s98b_{tag}_b1s{ss}", str(op_s)], text=True)
                b1_ops_files.append((ss, op_s))

            for vlen in (256, 128):
                ir_rt = GEN / f"ir_{tag}_rt_w{vlen}"
                ir_c0 = GEN / f"ir_{tag}_c0_w{vlen}"
                t_exp_rt0 = time.perf_counter()
                subprocess.run([str(exp_bin), str(ops0), str(ir_rt), "runtime", str(vlen)], env=env, check=True)
                exp_rt_ms = (time.perf_counter() - t_exp_rt0) * 1000.0
                subprocess.run([str(exp_bin), str(ops0_c), str(ir_c0), "const", str(vlen)], env=env, check=True)
                rt_lls = [ir_rt / f"s98b_{tag}_rt_op{i}_w{vlen}.ll" for i in range(n_ops)]
                c0_lls = [ir_c0 / f"s98b_{tag}_c0_op{i}_w{vlen}.ll" for i in range(n_ops)]
                with tempfile.TemporaryDirectory() as tw:
                    compile_ll_batch([rt_lls[0]], pathlib.Path(tw), vlen, env)
                rt_objs, rt_8c, rt_1c, rt_text = compile_ll_batch(rt_lls, BLD / f"obj_{tag}_rt_w{vlen}", vlen, env)
                c0_objs, c0_8c, c0_1c, c0_text = compile_ll_batch(c0_lls, BLD / f"obj_{tag}_c0_w{vlen}", vlen, env)
                objs_by_vlen[vlen].extend(rt_objs + c0_objs)
                b1_step_stats = []
                for ss, op_s in b1_ops_files:
                    with tempfile.TemporaryDirectory() as td:
                        tdp = pathlib.Path(td)
                        t_e0 = time.perf_counter()
                        subprocess.run([str(exp_bin), str(op_s), str(tdp / "ir"), "const", str(vlen)], env=env, check=True, stdout=subprocess.DEVNULL)
                        e_ms = (time.perf_counter() - t_e0) * 1000.0
                        s_lls = sorted((tdp / "ir").glob("*.ll"))
                        _, w8, w1, tb = compile_ll_batch(s_lls, tdp / "obj", vlen, env)
                        b1_step_stats.append({
                            "step": ss, "export_ms": round(e_ms, 2),
                            "llvm_8c_ms": round(w8, 2), "llvm_1c_ms": round(w1, 2),
                            "total_8c_ms": round(e_ms + w8, 2), "text_bytes": tb,
                        })
                b1_mean_llvm8 = sum(x["llvm_8c_ms"] for x in b1_step_stats) / len(b1_step_stats)
                b1_mean_tot8 = sum(x["total_8c_ms"] for x in b1_step_stats) / len(b1_step_stats)
                compile_report["workloads"][wname][f"w{vlen}"] = {
                    "ops": n_ops,
                    "b2_runtime_once_export_ms": round(exp_rt_ms, 2),
                    "b2_runtime_once_llvm_8c_ms": round(rt_8c, 2),
                    "b2_runtime_once_llvm_1c_ms": round(rt_1c, 2),
                    "b2_runtime_once_total_8c_ms": round(exp_rt_ms + rt_8c, 2),
                    "b2_runtime_text_bytes": rt_text,
                    "b1_const_step0_llvm_8c_ms": round(c0_8c, 2),
                    "b1_const_step0_text_bytes": c0_text,
                    "b1_const_5step_mean_llvm_8c_ms": round(b1_mean_llvm8, 2),
                    "b1_const_5step_mean_total_8c_ms": round(b1_mean_tot8, 2),
                    "b1_const_5step_samples": b1_step_stats,
                }
        (RES / "S98B_HOST_COMPILE.json").write_text(json.dumps(compile_report, indent=2) + "\n")

    # Emit dispatch headers (one for w256 RV2, one for w128 K230)
    for vlen in (256, 128):
        hdr = ["#pragma once", "#include <cstddef>", "using CastFn = void(*)(void*);", "extern \"C\" {"]
        for tag in ("hub", "qaoa"):
            for i in range(op_counts[tag]):
                hdr.append(f"void s98b_{tag}_rt_op{i}_w{vlen}(void*);")
                hdr.append(f"void s98b_{tag}_c0_op{i}_w{vlen}(void*);")
        hdr.append("}")
        for kind, suf in [("Runtime", "rt"), ("Const", "c0")]:
            for tag in ("hub", "qaoa"):
                arr = ", ".join(f"s98b_{tag}_{suf}_op{i}_w{vlen}" for i in range(op_counts[tag]))
                hdr.append(f"static CastFn k{tag}_{suf}[] = {{{arr}}};")
        hdr.append(f"static inline unsigned S98BNumOps(unsigned wk) {{ return wk == 0 ? {op_counts['hub']}u : {op_counts['qaoa']}u; }}")
        hdr.append("static inline CastFn S98BRuntimeKernel(unsigned wk, unsigned i) { return wk == 0 ? khub_rt[i] : kqaoa_rt[i]; }")
        hdr.append("static inline CastFn S98BConstKernel(unsigned wk, unsigned i) { return wk == 0 ? khub_c0[i] : kqaoa_c0[i]; }")
        (GEN / f"w{vlen}").mkdir(parents=True, exist_ok=True)
        (GEN / f"w{vlen}/s98b_cast_dispatch.h").write_text("\n".join(hdr) + "\n")

    # Link RV2 (256-bit) & K230 (128-bit) Experiment B binaries
    rv2 = json.loads((R11 / "build/rv2-p09/RESULT.json").read_text())
    k230 = json.loads((R11 / "build/k230-p09/RESULT.json").read_text())
    asm_names = ["s84_exact_fp32", "s84_exact_fp64", "s84_univ_fp32", "s84_univ_fp64", "s84_dense_fp64"]

    rv2_asm = [S85 / "build" / f"{nm}.o" for nm in asm_names]
    rv2_inc = [f"-I{GEN / 'w256'}", f"-I{S84 / 'generated'}", f"-I{S84 / 'src'}", f"-I{R16 / 'src'}", f"-I{R15 / 'src'}", f"-I{HERE}"]
    rv2_flags = [v.replace("-IBUILD_OUTPUT", f"-I{R11 / 'build/rv2-p09'}") for v in rv2["flags"]] + ["-ffp-contract=fast"]
    rv2_base = rv2_asm + objs_by_vlen[256] + [pathlib.Path(p) for p in rv2["parent_objects"]] + [R11 / "build/rv2-p09" / p for p in ["candidates.o", "full_cast.o", "clang_cast.o"]]
    rv2_elf = BLD / "s98b_rv2.elf"
    print("Linking s98b_rv2.elf...", flush=True)
    run_rsp([rv2["compiler"], *rv2_flags, *rv2_inc, *rv2["linkage"], HERE / "s98b_dynamic_bench.cc", *rv2_base, "-o", BLD / "s98b_rv2_unstripped.elf"], BLD / "link_rv2.log")
    subprocess.run(["riscv64-linux-gnu-strip", "--strip-all", "-o", str(rv2_elf), str(BLD / "s98b_rv2_unstripped.elf")], check=True)

    k230_asm = [S84 / "build" / f"{nm}.o" for nm in asm_names]
    k230_inc = [f"-I{GEN / 'w128'}", f"-I{S84 / 'generated'}", f"-I{S84 / 'src'}", f"-I{R16 / 'src'}", f"-I{R15 / 'src'}", f"-I{R11.parent / '20260917-contribution-r10/k230'}", f"-I{HERE}"]
    k230_base = k230_asm + objs_by_vlen[128] + [pathlib.Path(p) for p in k230["parent_objects"]] + [R11 / "build/k230-p09" / p for p in ["candidates.o", "full_cast.o", "clang_cast.o"]]
    k230_elf = BLD / "payload.elf"
    print("Linking K230 s98b payload.elf...", flush=True)
    run_rsp([k230["compiler"], *k230["flags"], *k230_inc, *k230["linkage"], HERE / "s98b_k230_main.cc", *k230_base, "-Wl,--start-group", "-lm", "-lrtthread", "-Wl,--end-group", "-o", BLD / "s98b_k230_unstripped.elf"], BLD / "link_k230.log")
    strip_musl = pathlib.Path(k230["compiler"]).parent / "riscv64-unknown-linux-musl-strip"
    subprocess.run([str(strip_musl), "--strip-all", "-o", str(k230_elf), str(BLD / "s98b_k230_unstripped.elf")], check=True)

    # QEMU VLEN=256 verification (6 continuous + 6 boundary steps per workload = 24 exact checks!)
    print("Running QEMU VLEN=256 verification on Experiment B (continuous + boundary steps)...", flush=True)
    res = subprocess.run([
        "qemu-riscv64", "-L", "/usr/riscv64-linux-gnu",
        "-cpu", "rv64,v=true,vlen=256,elen=64,vext_spec=v1.0",
        str(rv2_elf), str(S85 / "bundle/data/strong.table"), str(S85 / "bundle/data/novel.table"),
        str(HERE), "verify", "QEMU_S98B",
    ], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if res.returncode != 0:
        print(f"QEMU S98-B FAILED ({res.returncode}):\n{res.stderr}\n{res.stdout[-2000:]}")
        sys.exit(res.returncode)
    (RES / "qemu_vlen256_verify.jsonl").write_text(res.stdout)
    sums = [json.loads(l) for l in res.stdout.splitlines() if '"s98b-workload-summary"' in l]
    assert len(sums) == 2
    for s in sums:
        print(f"  PASS QEMU {s['workload']}: b2_err={s['b2_worst_err']:.2e} b3_err={s['b3_worst_err']:.2e} b4_err={s['b4_worst_err']:.2e} | "
              f"B4 hits={s['b4_hits']} misses={s['b4_misses']} boundary_misses={s['b4_boundary_misses']}", flush=True)

    # Package RV2 and K230 bundles
    for brd, elf_p, out_tar in [
        ("rv2", rv2_elf, BLD / "s98b_rv2_bundle.tar.xz"),
        ("k230", k230_elf, BLD / "s98b_k230_bundle.tar.xz"),
    ]:
        stage = BLD / f"stage_{brd}"
        if stage.exists(): shutil.rmtree(stage)
        stage.mkdir(parents=True)
        shutil.copytree(DATA, stage / "data")
        src_tbl = (S85 / "bundle/data") if brd == "rv2" else (S86 / "bundle/data")
        shutil.copy2(src_tbl / "strong.table", stage / "data/strong.table")
        shutil.copy2(src_tbl / "novel.table", stage / "data/novel.table")
        shutil.copy2(elf_p, stage / elf_p.name)
        subprocess.run(f"tar -cf - -C {shlex.quote(str(stage))} . | xz -T0 -6 > {shlex.quote(str(out_tar))}", shell=True, check=True)
        print(f"  Packaged {out_tar.name}: {out_tar.stat().st_size:,} B", flush=True)
    print("S98-B BUILD & QEMU VERIFY COMPLETE!")


if __name__ == "__main__":
    main()

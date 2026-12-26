"""Verify all 100 steps x 2 workloads against all 228 CAST B2 LLVM IR modules (%p.mat.arg loads)."""
import json
import re
from pathlib import Path

S98 = Path(__file__).resolve().parents[1] / "experiments/expB_dynamic_sweeps"
SUP_JSON = Path(__file__).resolve().parent / "b2_100step_rv64_support.json"

data = json.loads(SUP_JSON.read_text(encoding="utf-8"))
gen = S98 / "generated"

checked_modules = 0
for wk, ir_dirs in [
    ("hubbard_fsim_n16", [("ir_hub_rt_w128", "s98b_hub_rt_op", 128), ("ir_hub_rt_w256", "s98b_hub_rt_op", 256)]),
    ("maxcut_qaoa_n16", [("ir_qaoa_rt_w128", "s98b_qaoa_rt_op", 128), ("ir_qaoa_rt_w256", "s98b_qaoa_rt_op", 256)]),
]:
    max_abs_by_op = data[wk]["max_abs_by_op"]
    for ir_dir, pref, w in ir_dirs:
        total_scalars = 0
        total_ir_loaded = 0
        total_ir_complex = 0
        uncovered_gt_0 = 0
        uncovered_gt_tol = 0
        max_omitted_abs = 0.0
        const_fp_mul_literals = 0
        for oi, mvals in enumerate(max_abs_by_op):
            ll = gen / ir_dir / f"{pref}{oi}_w{w}.ll"
            if not ll.exists():
                raise FileNotFoundError(f"Missing CAST B2 LLVM IR module: {ll}")
            checked_modules += 1
            txt = ll.read_text(encoding="utf-8")
            bo = {0} if re.search(r"load\s+float,\s*ptr\s+%p\.mat\.arg\b", txt) else set()
            gm = {
                m.group(1): int(m.group(2))
                for m in re.finditer(r"(%[\w\.]+)\s*=\s*getelementptr\s+(?:inbounds\s+)?i8,\s*ptr\s+%p\.mat\.arg,\s*i64\s+(\d+)", txt)
            }
            for m in re.finditer(r"load\s+float,\s*ptr\s+(%[\w\.]+)\b", txt):
                if m.group(1) in gm:
                    bo.add(gm[m.group(1)])
            ir_f = {o // 4 for o in bo}
            total_scalars += len(mvals)
            total_ir_loaded += len(ir_f)
            total_ir_complex += len({i // 2 for i in ir_f})
            if re.search(r"fmul\s+.*,\s*-?\d+\.\d+e", txt):
                const_fp_mul_literals += 1
            for fi, mv in enumerate(mvals):
                if fi not in ir_f:
                    if mv > max_omitted_abs:
                        max_omitted_abs = mv
                    if mv > 0.0:
                        uncovered_gt_0 += 1
                    if mv > 3.6e-8:
                        uncovered_gt_tol += 1
        assert const_fp_mul_literals == 0, f"{ir_dir}: unexpected hardcoded fmul literal"
        assert uncovered_gt_tol == 0, f"{ir_dir}: uncovered slot > 3.6e-8 ({max_omitted_abs})"
        print(
            f"{wk:18s} {ir_dir:16s}: ops={len(max_abs_by_op)}, total_scalar_slots={total_scalars}, "
            f"IR_loaded_floats={total_ir_loaded}, IR_loaded_complex={total_ir_complex}, "
            f"uncovered(>0)={uncovered_gt_0}, uncovered(>3.6e-8)={uncovered_gt_tol}, "
            f"max_omitted_abs_all100steps={max_omitted_abs:.3e}, fmul_const_ops={const_fp_mul_literals}"
        )
assert checked_modules == 228, f"Expected 228 IR modules, checked {checked_modules}"
print(f"VERIFIED: All {checked_modules} w128/w256 CAST B2 LLVM IR modules cover 100/100 sweep steps at the 3.6e-8 threshold.")

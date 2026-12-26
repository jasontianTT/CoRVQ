"""K230 timings from three boots, including the 36 first-boot-only circuits."""
import json
import math
import pathlib
from collections import defaultdict

RES = pathlib.Path(__file__).resolve().parents[2] / "results/raw/s83"
SUITES = ["gate_safe", "pub_cast_span", "fresh_s1_cast_span", "fresh_s2_s5_span"]


def gmean(vals):
    vals = list(vals)
    return math.exp(sum(math.log(v) for v in vals) / len(vals))


def median(vals):
    s = sorted(vals)
    n = len(s)
    return 0.5 * (s[n // 2 - 1] + s[n // 2]) if n % 2 == 0 else s[n // 2]


def parse_boot_suite(boot_idx, suite):
    p = RES / f"boot{boot_idx}_{suite}.jsonl"
    if boot_idx == 1 and suite == "fresh_s2_s5_span":
        p = RES.parents[1] / "plotting_data/k230_boot1_59circuits_raw.jsonl"
    adms = []
    preps = []
    obs = []
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        r = json.loads(line)
        sc = r.get("schema")
        if sc == "s83-admission":
            adms.append(r)
        elif sc == "s83-prep":
            preps.append(r)
        elif sc == "s83-obs":
            obs.append(r)
    return adms, preps, obs


def compute_pair_metrics(obs_rows):
    """Group by (id, pair, left, right, block) -> ABBA ratio for execute_ns, with_conversion_ns, cycles, instret."""
    by_blk = defaultdict(dict)
    meta = {}
    for r in obs_rows:
        key = (r["id"], r["pair"], r["left"], r["right"])
        meta[key] = r["n"]
        by_blk[(key, r["block"])][r["position"]] = r

    by_case_pair = defaultdict(list)
    for (key, blk), pos_map in sorted(by_blk.items()):
        assert len(pos_map) == 4
        a0, b1, b2, a3 = pos_map[0], pos_map[1], pos_map[2], pos_map[3]
        rat_exec = math.sqrt((a0["execute_ns"] * a3["execute_ns"]) / (b1["execute_ns"] * b2["execute_ns"]))
        rat_conv = math.sqrt((a0["with_conversion_ns"] * a3["with_conversion_ns"]) / (b1["with_conversion_ns"] * b2["with_conversion_ns"]))
        rat_cyc = math.sqrt((a0["cycles"] * a3["cycles"]) / (b1["cycles"] * b2["cycles"]))
        rat_ins = math.sqrt((a0["instret"] * a3["instret"]) / (b1["instret"] * b2["instret"]))
        l_exec_ns = math.sqrt(a0["execute_ns"] * a3["execute_ns"])
        r_exec_ns = math.sqrt(b1["execute_ns"] * b2["execute_ns"])
        l_conv_ns = math.sqrt(a0["with_conversion_ns"] * a3["with_conversion_ns"])
        r_conv_ns = math.sqrt(b1["with_conversion_ns"] * b2["with_conversion_ns"])
        l_cyc = math.sqrt(a0["cycles"] * a3["cycles"])
        r_cyc = math.sqrt(b1["cycles"] * b2["cycles"])
        l_ins = math.sqrt(a0["instret"] * a3["instret"])
        r_ins = math.sqrt(b1["instret"] * b2["instret"])
        by_case_pair[key].append({
            "rat_exec": rat_exec,
            "rat_conv": rat_conv,
            "rat_cyc": rat_cyc,
            "rat_ins": rat_ins,
            "l_exec_ns": l_exec_ns,
            "r_exec_ns": r_exec_ns,
            "l_conv_ns": l_conv_ns,
            "r_conv_ns": r_conv_ns,
            "l_cyc": l_cyc,
            "r_cyc": r_cyc,
            "l_ins": l_ins,
            "r_ins": r_ins,
            "max_err": max(a0["error"], b1["error"], b2["error"], a3["error"]),
        })

    out = {}
    for key, blks in by_case_pair.items():
        # Match both circuit geometric estimator (gmean of 10 block ratios) and median estimator
        out[key] = {
            "n": meta[key],
            "gm_exec": gmean(x["rat_exec"] for x in blks),
            "med_exec": median([x["rat_exec"] for x in blks]),
            "gm_conv": gmean(x["rat_conv"] for x in blks),
            "med_conv": median([x["rat_conv"] for x in blks]),
            "gm_cyc": gmean(x["rat_cyc"] for x in blks),
            "gm_ins": gmean(x["rat_ins"] for x in blks),
            "l_exec_ms": gmean(x["l_exec_ns"] for x in blks) * 1e-6,
            "r_exec_ms": gmean(x["r_exec_ns"] for x in blks) * 1e-6,
            "l_conv_ms": gmean(x["l_conv_ns"] for x in blks) * 1e-6,
            "r_conv_ms": gmean(x["r_conv_ns"] for x in blks) * 1e-6,
            "l_cyc": gmean(x["l_cyc"] for x in blks),
            "r_cyc": gmean(x["r_cyc"] for x in blks),
            "l_ins": gmean(x["l_ins"] for x in blks),
            "r_ins": gmean(x["r_ins"] for x in blks),
            "l_cpi": gmean(x["l_cyc"] / x["l_ins"] for x in blks),
            "r_cpi": gmean(x["r_cyc"] / x["r_ins"] for x in blks),
            "max_err": max(x["max_err"] for x in blks),
        }
    return out


def family_of(cid):
    if "qaoa" in cid:
        return "QAOA"
    if "grid_rotation" in cid:
        return "Grid"
    if "random_pair" in cid:
        return "Pair"
    return "Public"


def analyze():
    boots = json.loads((RES / "BOOT_LEDGER.json").read_text(encoding="utf-8"))
    assert len(boots) == 3 and len({b["boot_id"] for b in boots}) == 3

    total_obs = 0
    total_adms = 0
    worst_state_err = 0.0
    sham_total = 0
    sham_pass = 0
    sham_min = 999.0
    sham_max = 0.0

    per_boot = {}
    prep_by_circuit = defaultdict(list)

    for b in boots:
        bi = b["boot_index"]
        bid = b["boot_id"]
        suite_maps = {}
        for s in b["suites"]:
            adms, preps, obs = parse_boot_suite(bi, s)
            if {o["boot_id"] for o in obs} != {bid}:
                raise ValueError(f"{s}: observations do not match ledger boot {bi}")
            total_adms += len(adms)
            total_obs += len(obs)
            for a in adms:
                assert a["correct"]
                worst_state_err = max(worst_state_err, a["error"])
            for pr in preps:
                prep_by_circuit[pr["id"]].append(pr)
            pm = compute_pair_metrics(obs)
            for (cid, pid, l, r), m in pm.items():
                worst_state_err = max(worst_state_err, m["max_err"])
                if r.endswith("_sham"):
                    sham_total += 1
                    # Per Section 5.4, isolated gate probes use median of 10 ABBA block ratios; circuits use geometric mean of 10 block ratios
                    ratio = m["med_exec"] if s == "gate_safe" else m["gm_exec"]
                    sham_min = min(sham_min, ratio)
                    sham_max = max(sham_max, ratio)
                    if 0.98 <= ratio <= 1.02:
                        sham_pass += 1
                    else:
                        print(f"Same-path check outside tolerance: boot={bi} suite={s} id={cid} pair={l}/{r} ratio={ratio:.4f} med={m['med_exec']:.4f} gm={m['gm_exec']:.4f} cyc_ratio={m['gm_cyc']:.4f}")
            suite_maps[s] = pm

        pub_pm = suite_maps["pub_cast_span"]
        fs1_pm = suite_maps["fresh_s1_cast_span"]
        fs25_pm = suite_maps.get("fresh_s2_s5_span")
        gate_pm = suite_maps["gate_safe"]

        def agg_pair(pm_list, left, right, field="gm_exec", filt=None):
            vals = []
            for pm in pm_list:
                for (cid, pid, l, r), m in pm.items():
                    if l == left and r == right and (filt is None or filt(cid)):
                        vals.append(m[field])
            return gmean(vals), len(vals), sum(v > 1.0 for v in vals)

        per_boot[bi] = {
            "boot_id": bid,
            # 14 Public circuits (3-boot)
            "pub14_m1_over_corvq": agg_pair([pub_pm], "component_m1", "corvq_fixed", "gm_exec")[0],
            "pub14_corvq_over_spansafe": agg_pair([pub_pm], "corvq_fixed", "corvq_span_safe", "gm_exec")[0],
            "pub14_m1_over_spansafe": agg_pair([pub_pm], "component_m1", "corvq_span_safe", "gm_exec")[0],
            "pub14_m1_over_spansafe_instret": agg_pair([pub_pm], "component_m1", "corvq_span_safe", "gm_ins")[0],
            "pub14_m1_over_corvq_instret": agg_pair([pub_pm], "component_m1", "corvq_fixed", "gm_ins")[0],
            "pub14_adcast_over_corvq_exec": agg_pair([pub_pm], "adapted_cast", "corvq_fixed", "gm_exec")[0],
            "pub14_adcast_over_corvq_conv": agg_pair([pub_pm], "adapted_cast", "corvq_fixed", "gm_conv")[0],
            "pub14_adcast_over_spansafe_exec": agg_pair([pub_pm], "adapted_cast", "corvq_span_safe", "gm_exec")[0],
            "pub14_adcast_over_spansafe_conv": agg_pair([pub_pm], "adapted_cast", "corvq_span_safe", "gm_conv")[0],
            # 9 Seed-1 Constructed (3-boot)
            "fresh9_m1_over_corvq": agg_pair([fs1_pm], "component_m1", "corvq_fixed", "gm_exec")[0],
            "fresh9_corvq_over_spansafe": agg_pair([fs1_pm], "corvq_fixed", "corvq_span_safe", "gm_exec")[0],
            "fresh9_m1_over_spansafe": agg_pair([fs1_pm], "component_m1", "corvq_span_safe", "gm_exec")[0],
            "fresh9_adcast_over_corvq_exec": agg_pair([fs1_pm], "adapted_cast", "corvq_fixed", "gm_exec")[0],
            "fresh9_adcast_over_corvq_conv": agg_pair([fs1_pm], "adapted_cast", "corvq_fixed", "gm_conv")[0],
            "fresh9_adcast_over_spansafe_exec": agg_pair([fs1_pm], "adapted_cast", "corvq_span_safe", "gm_exec")[0],
            "fresh9_adcast_over_spansafe_conv": agg_pair([fs1_pm], "adapted_cast", "corvq_span_safe", "gm_conv")[0],
            # 18 Gate probes (3-boot)
            "gate18_m1_over_spansafe": agg_pair([gate_pm], "component_m1", "corvq_span_safe", "med_exec")[0],
            "gate18_corvq_over_spansafe": agg_pair([gate_pm], "corvq_fixed", "corvq_span_safe", "med_exec")[0],
            "raw_maps": suite_maps,
        }
        if fs25_pm is not None:
            full45_stats = {
                "fresh45_m1_over_corvq": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_fixed", "gm_exec")[0], 4),
                "fresh45_corvq_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "corvq_fixed", "corvq_span_safe", "gm_exec")[0], 4),
                "fresh45_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec")[0], 4),
                "qaoa15_m1_over_corvq": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_fixed", "gm_exec", lambda c: "qaoa" in c)[0], 4),
                "qaoa15_corvq_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "corvq_fixed", "corvq_span_safe", "gm_exec", lambda c: "qaoa" in c)[0], 4),
                "qaoa15_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "qaoa" in c)[0], 4),
                "qaoa15_m1_over_spansafe_instret": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_ins", lambda c: "qaoa" in c)[0], 4),
                "qaoa12_5seed_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "qaoa_p4-n12" in c)[0], 4),
                "qaoa16_5seed_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "qaoa_p4-n16" in c)[0], 4),
                "qaoa20_5seed_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "qaoa_p4-n20" in c)[0], 4),
                "grid15_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "grid" in c)[0], 4),
                "pair15_m1_over_spansafe": round(agg_pair([fs1_pm, fs25_pm], "component_m1", "corvq_span_safe", "gm_exec", lambda c: "pair" in c)[0], 4),
            }

    # Compute 3-boot min..max ranges + 3-boot geometric mean across all metrics
    metric_keys = [k for k in per_boot[1] if k not in ("boot_id", "raw_maps")]
    ranges_3boot = {}
    for k in metric_keys:
        vals = [per_boot[bi][k] for bi in [1, 2, 3]]
        ranges_3boot[k] = {
            "boot1": round(vals[0], 4),
            "boot2": round(vals[1], 4),
            "boot3": round(vals[2], 4),
            "min": round(min(vals), 4),
            "max": round(max(vals), 4),
            "mean_3boot": round(gmean(vals), 4),
        }

    # Detailed hardware PMU (rdcycle, rdinstret, CPI) breakdown on key gate probes & circuits (3-boot mean)
    pmu_cases = {}
    # Gate probes: compare M1 vs Fixed CoRVQ vs Unguarded Span(>=2) vs Guarded Span-Safe
    for gname in [
        "gate_block2_n20_q024",
        "gate_block4_n12_q346",
        "gate_block4_n20_q346",
        "gate_block2_n12_q346",
        "gate_block2_n20_q346",
        "gate_diagonal_n12_q346",
        "gate_diagonal_n20_q346",
    ]:
        # pair (1, 2) gives M1 (l) & Fixed CoRVQ (r); pair (2, 5) gives Fixed (l) & Span>=2 (r); pair (1, 6) gives M1 (l) & Span-Safe (r)
        m1_ins = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 4, "component_m1", "corvq_span_safe")]["l_ins"] for bi in [1, 2, 3])
        m1_cpi = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 4, "component_m1", "corvq_span_safe")]["l_cpi"] for bi in [1, 2, 3])
        fx_ins = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 1, "component_m1", "corvq_fixed")]["r_ins"] for bi in [1, 2, 3])
        fx_cpi = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 1, "component_m1", "corvq_fixed")]["r_cpi"] for bi in [1, 2, 3])
        ug_ins = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 2, "corvq_fixed", "corvq_span_ge2")]["r_ins"] for bi in [1, 2, 3])
        ug_cpi = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 2, "corvq_fixed", "corvq_span_ge2")]["r_cpi"] for bi in [1, 2, 3])
        sf_ins = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 4, "component_m1", "corvq_span_safe")]["r_ins"] for bi in [1, 2, 3])
        sf_cpi = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 4, "component_m1", "corvq_span_safe")]["r_cpi"] for bi in [1, 2, 3])
        sf_sp = gmean(per_boot[bi]["raw_maps"]["gate_safe"][(gname, 4, "component_m1", "corvq_span_safe")]["med_exec"] for bi in [1, 2, 3])
        pmu_cases[gname] = {
            "M1_instret": round(m1_ins, 1), "M1_CPI": round(m1_cpi, 3),
            "Fixed_instret": round(fx_ins, 1), "Fixed_CPI": round(fx_cpi, 3),
            "Unguarded_instret": round(ug_ins, 1), "Unguarded_CPI": round(ug_cpi, 3),
            "SpanSafe_instret": round(sf_ins, 1), "SpanSafe_CPI": round(sf_cpi, 3),
            "M1_over_SpanSafe_speedup": round(sf_sp, 4),
        }

    # Per-circuit 3-boot table for 14 public + 9 fresh_s1 (with PMU + End-to-End Prep + CAST Compile Amortization!)
    cast_comp_file = RES / "CAST_HOST_COMPILE_BENCHMARK.json"
    cast_comp = {r["id"]: r for r in json.loads(cast_comp_file.read_text(encoding="utf-8"))["circuits"]}

    e2e_rows = []
    for sname in ["pub_cast_span", "fresh_s1_cast_span"]:
        cids = sorted({k[0] for k in per_boot[1]["raw_maps"][sname]})
        for cid in cids:
            # Pair 4 = (8, 6) adapted_cast vs corvq_span_safe; Pair 5 (pub) or Pair 4 (fresh_s1) -> look up by mode names!
            def get_m(bi, l_name, r_name):
                for (c, pid, l, r), m in per_boot[bi]["raw_maps"][sname].items():
                    if c == cid and l == l_name and r == r_name:
                        return m
                raise KeyError((cid, l_name, r_name))

            m_ac_ss = [get_m(bi, "adapted_cast", "corvq_span_safe") for bi in [1, 2, 3]]
            m_m1_ss = [get_m(bi, "component_m1", "corvq_span_safe") for bi in [1, 2, 3]]
            m_fx_ss = [get_m(bi, "corvq_fixed", "corvq_span_safe") for bi in [1, 2, 3]]

            prep_list = prep_by_circuit[cid]
            prep_ms = gmean(p["total_prep_ns"] * 1e-6 for p in prep_list)
            fuse_ms = gmean(p["fuse_ns"] * 1e-6 for p in prep_list)
            cls_ms = gmean(p["classify_ns"] * 1e-6 for p in prep_list)
            parse_ms = gmean(p["parse_ns"] * 1e-6 for p in prep_list)

            ss_exec_ms = gmean(x["r_exec_ms"] for x in m_ac_ss)
            ac_exec_ms = gmean(x["l_exec_ms"] for x in m_ac_ss)
            ac_conv_ms = gmean(x["l_conv_ms"] for x in m_ac_ss)

            comp_info = cast_comp.get(cid, {})
            ac_comp_8c_ms = comp_info.get("adapted_cast_compile_8core_ms", 0.0)
            ac_comp_1c_ms = comp_info.get("adapted_cast_compile_1core_ms", 0.0)
            rt_comp_8c_ms = comp_info.get("runtime_cast_compile_8core_ms", 0.0)

            # Single-shot end-to-end latency (parse + fuse + prepare/compile + execute w/ standard state interface):
            # CoRVQ-Span-Safe: prep_ms (on K230, 0 ms compile) + ss_exec_ms
            # Adapted CAST (8-core host compile): parse_ms + fuse_ms + ac_comp_8c_ms + ac_conv_ms
            ss_1shot_ms = prep_ms + ss_exec_ms
            ac_1shot_8c_ms = parse_ms + fuse_ms + ac_comp_8c_ms + ac_conv_ms
            ac_1shot_1c_ms = parse_ms + fuse_ms + ac_comp_1c_ms + ac_conv_ms

            # Multi-shot fixed-circuit break-even N* (with standard conversion per shot):
            # If ac_conv_ms >= ss_exec_ms, CoRVQ-Span-Safe wins EVERY shot -> Adapted CAST NEVER breaks even (inf)!
            # Otherwise N* = (ac_comp_8c_ms - cls_ms) / (ss_exec_ms - ac_conv_ms)
            if ac_conv_ms >= ss_exec_ms:
                breakeven_shots_conv = "never (Span-Safe faster per shot)"
            else:
                breakeven_shots_conv = round(max(0.0, ac_comp_8c_ms - cls_ms) / (ss_exec_ms - ac_conv_ms), 1)

            if ac_exec_ms >= ss_exec_ms:
                breakeven_shots_pure = "never (Span-Safe faster per shot)"
            else:
                breakeven_shots_pure = round(max(0.0, ac_comp_8c_ms - cls_ms) / (ss_exec_ms - ac_exec_ms), 1)

            e2e_rows.append({
                "id": cid,
                "family": family_of(cid),
                "m1_over_spansafe_3boot": [round(x["gm_exec"], 4) for x in m_m1_ss],
                "m1_over_spansafe_gm": round(gmean(x["gm_exec"] for x in m_m1_ss), 4),
                "corvq_over_spansafe_gm": round(gmean(x["gm_exec"] for x in m_fx_ss), 4),
                "adcast_over_spansafe_exec_gm": round(gmean(x["gm_exec"] for x in m_ac_ss), 4),
                "adcast_over_spansafe_conv_gm": round(gmean(x["gm_conv"] for x in m_ac_ss), 4),
                "m1_instret_M": round(gmean(x["l_ins"] for x in m_m1_ss) * 1e-6, 3),
                "spansafe_instret_M": round(gmean(x["r_ins"] for x in m_m1_ss) * 1e-6, 3),
                "adcast_instret_M": round(gmean(x["l_ins"] for x in m_ac_ss) * 1e-6, 3),
                "m1_cpi": round(gmean(x["l_cpi"] for x in m_m1_ss), 3),
                "spansafe_cpi": round(gmean(x["r_cpi"] for x in m_m1_ss), 3),
                "adcast_cpi": round(gmean(x["l_cpi"] for x in m_ac_ss), 3),
                "k230_parse_ms": round(parse_ms, 3),
                "k230_fuse_ms": round(fuse_ms, 3),
                "k230_classify_ms": round(cls_ms, 3),
                "k230_total_prep_ms": round(prep_ms, 3),
                "spansafe_exec_ms": round(ss_exec_ms, 3),
                "adcast_exec_ms": round(ac_exec_ms, 3),
                "adcast_conv_ms": round(ac_conv_ms, 3),
                "adcast_compile_8c_ms": ac_comp_8c_ms,
                "adcast_compile_1c_ms": ac_comp_1c_ms,
                "rtcast_compile_8c_ms": rt_comp_8c_ms,
                "spansafe_1shot_e2e_ms": round(ss_1shot_ms, 3),
                "adcast_1shot_e2e_8c_ms": round(ac_1shot_8c_ms, 3),
                "e2e_1shot_speedup_8c": round(ac_1shot_8c_ms / ss_1shot_ms, 2),
                "e2e_1shot_speedup_1c": round(ac_1shot_1c_ms / ss_1shot_ms, 2),
                "breakeven_shots_with_conv_8c": breakeven_shots_conv,
                "breakeven_shots_pure_exec_8c": breakeven_shots_pure,
            })

    # Check zero-regression count across all 77 cases (3-boot mean of corvq_fixed vs corvq_span_safe >= 0.985)
    reg_check = []
    for s in SUITES:
        cids = sorted({k[0] for k in per_boot[1]["raw_maps"][s]})
        for cid in cids:
            vals = []
            for bi in [1, 2, 3]:
                if s not in per_boot[bi]["raw_maps"]:
                    continue
                for (c, pid, l, r), m in per_boot[bi]["raw_maps"][s].items():
                    if c == cid and l == "corvq_fixed" and r == "corvq_span_safe":
                        vals.append(m["med_exec"] if s == "gate_safe" else m["gm_exec"])
            reg_check.append((cid, gmean(vals)))
    min_fx_over_ss = min(reg_check, key=lambda x: x[1])

    pub_e2e = [r for r in e2e_rows if r["family"] == "Public"]
    con_e2e = [r for r in e2e_rows if r["family"] != "Public"]

    summary = {
        "boots": len(boots),
        "distinct_boot_ids": [b["boot_id"] for b in boots],
        "cases_boot1_full_coverage": 77,
        "cases_3boot_replicated": 41,
        "total_case_evaluations": sum(len(per_boot[bi]["raw_maps"][s]) for bi in [1, 2, 3] for s in per_boot[bi]["raw_maps"]),
        "total_admissions": total_adms,
        "total_observations": total_obs,
        "sham_controls_passed": f"{sham_pass}/{sham_total}",
        "sham_ratio_range": [round(sham_min, 4), round(sham_max, 4)],
        "worst_state_error": worst_state_err,
        "min_corvq_over_spansafe_across_all_77_cases": [min_fx_over_ss[0], round(min_fx_over_ss[1], 4)],
        "three_boot_aggregates": ranges_3boot,
        "full_45_constructed_5seed_summary": full45_stats,
        "e2e_cohort_summary": {
            "public_14_gm_prep_ms": round(gmean(r["k230_total_prep_ms"] for r in pub_e2e), 3),
            "public_14_gm_classify_ms": round(gmean(r["k230_classify_ms"] for r in pub_e2e), 3),
            "public_14_gm_spansafe_1shot_ms": round(gmean(r["spansafe_1shot_e2e_ms"] for r in pub_e2e), 3),
            "public_14_gm_adcast_compile_8c_ms": round(gmean(r["adcast_compile_8c_ms"] for r in pub_e2e), 2),
            "public_14_gm_adcast_compile_1c_ms": round(gmean(r["adcast_compile_1c_ms"] for r in pub_e2e), 2),
            "public_14_gm_1shot_speedup_8c": round(gmean(r["e2e_1shot_speedup_8c"] for r in pub_e2e), 2),
            "public_14_gm_1shot_speedup_1c": round(gmean(r["e2e_1shot_speedup_1c"] for r in pub_e2e), 2),
            "constructed_9_gm_1shot_speedup_8c": round(gmean(r["e2e_1shot_speedup_8c"] for r in con_e2e), 2),
            "constructed_9_gm_1shot_speedup_1c": round(gmean(r["e2e_1shot_speedup_1c"] for r in con_e2e), 2),
        },
        "gate_pmu_attribution": pmu_cases,
        "per_circuit_23_detail": e2e_rows,
    }
    return summary


if __name__ == "__main__":
    print(json.dumps(analyze(), indent=2))

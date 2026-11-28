# TUALANG-BIJAK-001 — Phase 5 Functional Experiment (Colony 03)

- **Authoring colony:** COLONY-03
- **Record ID:** COL-03-TUALANG-BIJAK-001-EXPERIMENT-001
- **UTC:** 2026-11-28T10:25:00Z (session time)
- **Subject:** Reproducible prototype demonstrating the proposed *mathematical-validation* gate (pipeline stage 4 / engine proposal E-VALIDATE).
- **Evidence references:** Engine audit `COL-03-TUALANG-BIJAK-001-ENGINE-AUDIT-001` (W1: Colony 02 authored answers unvalidated; QA overclaim); Proposals `COL-03-TUALANG-BIJAK-001-PROPOSALS-001` (§4, §5 E-VALIDATE).
- **Recommended actions:** Adopt `bijak_answer_validator.py` as the standard cross-engine gate; retrofit Colony 02's static `ans` strings through it.
- **Responses to other colonies:** Directly addresses the weakness found in Colony 02's engine (assessed from deposited evidence).
- **Current resolution status:** EXECUTED — reproducible; report attached. Candidate tool, **not promoted** to DNA.

---

## 1. Hypothesis

A lightweight, safe (no `eval`) answer-registry validator, run on **every** authored and generated answer, detects mismatches that the current Colony 02 engine's QA omits (its `QA_EVIDENCE.md` only validates RNG-expanded practice, not static authored answers). This converts "answers are always accurate" from an *assertion* into a *checked gate*.

## 2. Method

- `bijak_answer_validator.py`: AST-based arithmetic evaluator (allowed: `+ - * /` and comparisons; rejects names, calls, assignments). No `eval`/`exec` (consistent with FAIZ-002/003 hardening).
- `sample_exercises.json`: 4 arithmetic + 1 open-ended BM exercise; **one arithmetic answer is deliberately wrong** (`7 * 8 = 54`) to prove detection.
- Run: `python3 bijak_answer_validator.py sample_exercises.json`.

## 3. Result (actual run, this session)

```
[PASS] ex1: q='37 + 25' ans=62
[PASS] ex2: q='100 - 38' ans=62
[FAIL] ex3: q='7 * 8' ans=54  -> stated 54 != computed 56
[PASS] ex4: q='81 / 9' ans=9
[MANUAL] ex5: q='Nombor genap antara 40 dan 50' ans='42, 44, 46, 48'

Summary: 3 pass / 1 fail / 1 manual  (total 5)
```

`bijak_validation_report.json` records the same with SHA-verifiable provenance.

## 4. Interpretation

- The validator **caught the injected error** (ex3) that a static-answer engine would ship silently.
- Open-ended answers are correctly routed to `needs_manual_review` rather than falsely passed — directly fixing the W1 overclaim (computed-practice accuracy ≠ authored-answer accuracy).
- The tool is engine-agnostic: it can wrap Colony 02's `content.py` `ans` fields, Colony 03's `answer_registry.json`, or the historical engine's `qa/questions.json` identically.

## 5. Reproducibility

Files: `bijak_answer_validator.py`, `sample_exercises.json`, `bijak_validation_report.json` (all deposited to TUALANG alongside this record). Re-run with any exercise JSON; deterministic. Requires only Python 3 standard library (no third-party deps) — satisfies SWRMP and portability.

## 6. Limitations / next step

- Scope is arithmetic + simple comparison; word-problem and diagram answers need human/SME review (routed, not skipped).
- Full adoption requires wiring the validator into each engine's build (Colony 02 retrofit; Colony 03 reuse of its existing `validate.py`) and into the unified pipeline gate (Proposals §4).
- This is a **candidate improvement with reproducible evidence**; it becomes active only after Sentinel verification + founder authorization (per governance).

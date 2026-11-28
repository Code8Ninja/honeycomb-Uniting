# 06 · Production Methodology
**Mission:** COL-12-BIJAK-FIRSTSTEP-001

## 1. Pipeline (deterministic, reproducible)
```
build_all.py
 ├─ typst compile book_pupil.typ (pass 1)  → metadata anchors
 ├─ typst.query("metadata")                → item_page_map.json + pages.json (TOC)
 ├─ typst compile book_pupil.typ (pass 2)  → TOC resolved; stability re-verified
 ├─ build_registry.py                      → item_registry.json
 │    └─ EVERY arithmetic answer computed via INHERITED safe_eval
 │       (mission/inheritance/tools/bijak_answer_validator.py, Colony-03/TUALANG lineage)
 ├─ validate_registry.py                   → independent re-computation of all 71 arithmetic answers
 ├─ typst compile book_answers.typ         ← registry snapshot (item_registry_local.json)
 ├─ typst compile book_guide.typ           ← pages.json (live page references)
 └─ sha256 + byte sizes → mission/qa/build_manifest.json → deliverables 01–03

qa_render.py
 ├─ render EVERY page of EVERY PDF at 150 dpi → mission/qa/render/<book>/page_NN.png
 ├─ automated checks: A4 geometry, embedded fonts, text extraction, non-empty pages,
 │    answer-leak scan (pupil book), raw-code-span scan
 └─ 2×3 contact sheets at 100 dpi → mission/qa/_view/sheet_*.png (human 100% inspection)
```

## 2. Design system
`lib_kiki.typ` — A4; palette C-paper/ink/soft/guide + 10 accent colours; fonts Fredoka One / Baloo 2 / Nunito (+ DejaVu Sans fallback for →, •, −, “ ”); helpers: activity panels, task pills, contoh/bantuan/cabaran banners, obj() vector object set (8 kinds, stroke-aware for colouring pages), crossed() red-X take-away overlay, tenframe, numline (jump arcs, circled marks), bondhouse, eq with blank boxes, traceDigit, maze, picto, cutcard, choicesRow, seqRow.

## 3. Engineering discipline observed
- Every pupil item is anchored `itA("<id>")` → **196 anchors**; page map queried from compiled PDF, so the answer book and guide reference *actual* page numbers, and the registry is provably complete against the book (bidirectional ID check, zero gaps).
- Two-pass compile with page-map stability assertion (fixed-point check across passes).
- Duplicate-anchor assertion in the query step.
- Registry ↔ book ID parity check (scripted, both directions).
- All arithmetic computed, never hand-typed; re-validated by a second independent code path importing the same inherited module.
- Typst 0.15 API adaptations recorded in the defect register (place() has no width/height in 0.15; polygon vertices are variadic; place() takes a single body; range() step is `step:`-named; no `.type()` method; `per-row` params forbidden; par fusion fixes).

## 4. QA gate (§12)
20 named checks listed in 07_Quality_Assurance_Report.md; **every page rendered and human-inspected via contact sheets**; statuses PASS / FAIL / MANUAL REVIEW REQUIRED / NOT TESTED / INSUFFICIENT EVIDENCE; skipped ≠ PASS; no SEALED claim (no independent Sentinel runtime in this environment).

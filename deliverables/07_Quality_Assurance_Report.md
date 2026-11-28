# 07 · Quality Assurance Report
**Mission:** COL-12-BIJAK-FIRSTSTEP-001 · **Date:** 2026-11-28 (UTC)
**Books:** 01 pupil (62 pp) · 02 answers (39 pp) · 03 guide (16 pp)
**Verification basis:** automated checks (PyMuPDF/pypdf) + **100% page render at 150 dpi + human visual inspection via 21 contact sheets (2×3, 100 dpi)**

Status vocabulary per §12: PASS / FAIL / MANUAL REVIEW REQUIRED / NOT TESTED / INSUFFICIENT EVIDENCE. Skipped checks are NOT marked PASS.

## Named checks
| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Page count & structure (62/39/16) | PASS | qa/automated_checks.json, build_manifest.json |
| 2 | A4 geometry all 117 pages (±3 pt) | PASS | automated_checks `a4_all` |
| 3 | No empty pages (text or image on every page) | PASS | automated_checks `empty_pages` = [] |
| 4 | Fonts embedded, subsetted (Fredoka/Baloo2/Nunito) | PASS | automated_checks `fonts` |
| 5 | No fallback-font text spans (Libertinus) in answers+guide | PASS | span scan post-fix |
| 6 | Fallback font present but carries NO visible text (pupil) | PASS with note | span scan: embedded node, zero text spans |
| 7 | Answer-leak scan on pupil book (adult-only terms) | PASS | leak_scan = [] |
| 8 | Raw-code-span scan on all 3 books (`txt(`, `itA(`, …) | PASS | post-fix scan = NONE |
| 9 | Registry ↔ book ID parity (both directions) | PASS | 196 anchors = 196 registry IDs |
| 10 | Duplicate anchor check | PASS | build_all query assertion |
| 11 | Page-map stability across compile passes | PASS | fixed-point assertion in build_all |
| 12 | All 71 arithmetic answers computed (inherited safe_eval) | PASS | item_registry.json |
| 13 | Independent re-validation of all arithmetic answers | PASS 71/71 | qa/registry_validation.json |
| 14 | Answer coverage: every objectively assessable item in answer book | PASS | 196 items incl. guidance-type entries |
| 15 | 100% pages rendered 150 dpi | PASS | qa/render/{pupil,answers,guide}/ |
| 16 | 100% pages human-inspected (contact sheets) | PASS | 21 sheets reviewed; defects found were fixed and re-rendered |
| 17 | U7 make-10 pairing correctness (6 distinct houses) | PASS | visual: sheet_pupil_06 p35; registry U7-A7-1..6 = 9,8,7,6,5,4 |
| 18 | U8 crossed-object pictures match expressions | PASS | visual: sheet_pupil_07 pp39–40 |
| 19 | No colony codes/technical jargon on pupil pages | PASS | visual inspection + text extraction |
| 20 | TOC page numbers correct (two-pass) | PASS | TOC text extraction matches page map |

## MANUAL REVIEW REQUIRED (honest limitations)
- **M-1** Pedagogical voice/naturalness of BM for 6–7-year-olds: drafted to perarma vocabulary guidelines; no Malaysian early-childhood educator reviewed the text. NOT independently verified.
- **M-2** Print-colour fidelity (CMYK conversion, paper stock) not tested — no physical proof.

## NOT TESTED
- Child usability testing (no test population available).
- Physical binding/print shop preflight (bleed, crop marks — book uses full-bleed cover; interior has margins).

## INSUFFICIENT EVIDENCE
- **G-2 (Entry gate)** COL-10-BIJAK-FIRSTSTEP-001 deposit folder EMPTY → no inherited first-step content could be verified; the book was built from examined curriculum excerpts instead. Recorded in 09/11.

## Acceptance gates
| Gate | Status |
|---|---|
| No unresolved critical math errors | **MET** (all arithmetic computed+re-validated; visual audit of picture items) |
| No unsolvable questions | **MET** (every item has a determinate answer or explicit guidance; U4 maze path verified visually) |
| Complete answer coverage | **MET** (196/196, bidirectional parity) |
| No defective substantial duplication | **MET** (unit accent colours differ; layouts verified distinct) |
| No material unresolved defects | **MET** (register 09 shows all build defects RESOLVED) |
| No misleading claims | **MET** (alignment claims limited to examined excerpts; KSPK/KP2027 not claimed) |
| No fabricated validation | **MET** (only executed checks reported; MANUAL/NOT TESTED marked as such) |
| No SEALED claim | **HELD** (no independent Sentinel available in runtime) |

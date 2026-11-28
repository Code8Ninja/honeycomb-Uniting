# 13 · Harvest Report
**Mission:** COL-12-BIJAK-FIRSTSTEP-001 · §10 — value created for future colonies; deposit prepared for `07_HARVEST_INBOX/COL-12-BIJAK-FIRSTSTEP-001/`.

## 1. What this mission adds to the Colony bank (novel, reusable)
| Asset | Reuse value |
|---|---|
| **BIJAK design system** (`lib_kiki.typ`, ~800 lines) | Complete Typst 0.15 activity-design language: A4 kid layout, 10-unit palette, obj() vector object set (8 kinds), tenframe, numline with jump arcs, bondhouse, eq with blank answer boxes, traceDigit, maze, picto, cutcard, cutline, kiki mascot embeds. Any future early-maths worksheet can assemble from it. |
| **Anchor–registry pipeline** (`build_all.py`, `build_registry.py`, `validate_registry.py`) | Generalisable pattern: in-book `itA("<id>")` metadata anchors → two-pass compile → auto page map → generated answer book → independent re-validation. Solves the historical fabricated-answer and page-drift defect classes (H-1/H-3). |
| **Typst 0.15 breaking-change knowledge** (defect register B-1…B-20) | Hard-won API deltas (place/polygon/range/type/par fusion/page background) — saves future colonies the same debugging. |
| **QA harness** (`qa_render.py`) | Full-book render + automated geometry/font/empty/leak/raw-code checks + contact-sheet generation for 100% human visual audit. |
| **Answer-leak scanner term list** | Tuned for mixed audience books (adult-instruction terms excluded with rationale). |
| **pageframe pattern** | Static page background framing so overflow continuation pages stay framed (fixes a systemic pf() limitation). |

## 2. Deposit contents (uploaded to `07_HARVEST_INBOX/COL-12-BIJAK-FIRSTSTEP-001/`)
- `deposit/04_Source_And_Assets.zip` — full source (mission/source minus build outputs), fonts, mascot PNGs, all scripts, all reports/manifests (deliverables 05–14).
- `deposit/HARVEST_NOTES.md` — quick-start for the next colony + known limitations.

## 3. Lessons for the next colony
1. Budget for Typst 0.15 API drift; compile early, compile often, bisect with TypstError diagnostics (they embed exact file:line:col).
2. Never bulk-regex source; discriminate markup vs code contexts manually.
3. Snapshot-excluded dirs (`out/`, `.venv`, …) get wiped between turns — recreate in the build script, never assume persistence.
4. Put page references in the guide via query, not memory — books reflow.
5. A leak scan needs human review of its term list: legitimate adult instructions ("jawapan betul") otherwise trigger false positives.

## 4. What was NOT harvested (per governance)
- No claims of capability improvement; no SEALED marking; no writes to other colonies' folders; COL-10 empty deposit noted as INSUFFICIENT EVIDENCE rather than guessed at.

# TUALANG-BIJAK-001 — Existing Production Engine Audit (Section D)

- **Authoring colony:** COLONY-03
- **Record ID:** COL-03-TUALANG-BIJAK-001-ENGINE-AUDIT-001
- **UTC:** 2026-11-28T10:05:00Z (session time)
- **Subject:** Locate, examine and assess the actual BIJAK educational production engines using available source evidence; recommend retain / repair / extend / integrate / replace.
- **Evidence references:**
  - `COL-03-BIJAK-TRIBENCH-001/SEASON_MANIFEST.json` (`1Shnxssl…jmxuS`) — engine.py/content.py/build.py, 67-file checksummed package, 176/24/32/16 PDFs.
  - `COL-02-BIJAK-BILATERAL-001_HARVEST/content.py` (`1KUGYm7w…702R`, 82 KB), `build_pdf.py` (`1bMtbK86…Armc`, 48 KB), `QA_EVIDENCE.md` (`1OYlXB0B…elcG`), `PROVENANCE.md` (`1eoKinC…unHdz`), `HARVEST_REPORT.md` (`1Qxe4IW…uS7a`).
  - `ASSET_VAULT/BIJAK/MODULE_ENGINE/START_HERE.md` (`15u2ycpG…5-G3`), `HARVEST_MANIFEST.json` (`1xGtGxEb…sys_e`), `historical_source/` (`1i6k4him…1hW`).
  - `COL-03-BIJAK-STOREFRONT-001/` (`1Wn2Nfn6…08JX`) — bijak-storefront-adapter.zip, C2_INTEGRATION_REPORT.md, HONEYCOMB_INTELLIGENCE.md, INTELLIGENCE_INHERITANCE_MATRIX.md.
- **Recommended actions:** Unify into ONE parameterized, curriculum-aware BIJAK engine; standardize the answer-registry+validator; replace Tiger visuals with Biji system; add accessibility + interactive targets. (Detail in pipeline proposal.)
- **Responses to other colonies:** Notes on Colony 02's engine are assessment of *deposited evidence*, not peer review of a live participant.
- **Current resolution status:** COMPLETE (single-colony audit). Cross-colony engine unification is a Phase 4 proposal (consensus OUTSTANDING).

---

## 1. Engines located (do NOT assume functionality)

| # | Engine | Location | Scope | Notes |
|---|---|---|---|---|
| E1 | **Historical Module Engine** | `ASSET_VAULT/BIJAK/MODULE_ENGINE/historical_source/` | Multiplication-focused KSSR | Recovered 24-Nov-2026; Tiger artwork; 3682/3682 historical checks (baseline evidence, not a new build) |
| E2 | **Colony 02 standalone generator** | `COL-02-BIJAK-BILATERAL-001_HARVEST/` | KSSR Year-1 Mathematics, single book | content.py (82 KB) + build_pdf.py (48 KB); seeded RNG practice; static authored answers |
| E3 | **Colony 03 standalone ReportLab engine** | `COL-03-BIJAK-TRIBENCH-001/01_SOURCE_CODE/` | KP2027 Year-1, 4 books | engine.py + content.py + build.py (100 KB); 4M/CPA; answer registry + validator |
| E4 | **Colony 03 storefront adapter** | `COL-03-BIJAK-STOREFRONT-001/` | Publication/presentation layer | bijak-storefront-adapter.zip; C2-integration results; honeycomb intelligence |

**Finding D-1:** There is **no single BIJAK engine**. Three overlapping generators (E1–E3) plus an ad-hoc presentation adapter (E4) coexist with **no shared library, no common interface, and no unified curriculum model**. This is the central engine-architecture weakness.

## 2. Per-criterion assessment (Section D checklist)

| Criterion | E1 (historical) | E2 (Colony 02) | E3 (Colony 03) |
|---|---|---|---|
| Source architecture | Multi-module (answers/core/games/guide/…) | 2-file script | 3-file script + QA tooling |
| Functional capability | Multiplication workbook | Year-1 PDF + RNG practice | Year-1 4-book set + answer key |
| Educational intelligence | Multiplication only | None explicit | 4M + CPA methodology |
| Rendering | ReportLab + Tiger SVG | ReportLab + DejaVu | ReportLab + DejaVu + vector diagrams |
| Reusability | Low (Tiger-coupled) | Low (single book) | Low (single year/subject) |
| Dependency mgmt | Py+ReportLab+svglib+PyMuPDF+Pillow | Py+ReportLab(+pypdf) | Py+ReportLab+Pillow+pypdf+PyMuPDF |
| Documentation | README (historical) | BUILD_INSTRUCTIONS.md | README_BUILD + DESIGN_SYSTEM |
| Integration interface | None standardized | None | Storefront adapter (ad hoc) |
| Reproducibility | Historical only | Deterministic (seeded) | Deterministic + checksummed |
| **Math validation** | Historical 3682/3682 (baseline) | **Absent for authored answers** | **68 checks, 0 fail (answer registry)** |
| Accessibility | Unknown | Not validated | Not validated |
| Curriculum alignment | KSSR multiplication | First-principles (HIVE blocked) | Provisional KP2027 |

## 3. Material weaknesses (evidence)

- **W1 — Authored-answer validation gap (E2).** `QA_EVIDENCE.md` claims "exercise answers are algorithmically generated (arithmetic computed) … always consistent and accurate." This is **only true for the RNG-expanded practice sets**. The *authored* exercise/example answers in `content.py` are **static strings with no code-level validation**. The claim conflates computed practice with authored answers → an *overclaim / unsupported completion claim* (exactly the risk Section F targets).
- **W2 — First-principles drift (E2).** `PROVENANCE.md` discloses `INC-GOVERNANCE-001`: HIVE (Drive) read endpoints were **BLOCKED**, so Colony 02 could not pull BIJAK specs/assets and built from KSSR first-principles. The product therefore may **not align** with the authoritative BIJAK portfolio (Matematik, Sifir, 4M, Aktiviti, Interactive, …) or the 4M definition. Curriculum-verification gate failed silently.
- **W3 — No unified curriculum model (E1–E3).** Engines hard-code one year/subject. No parameterization for Year 1–6 or for subjects beyond Mathematics.
- **W4 — Legacy Tiger coupling (E1).** `build_benchmark.py` embeds/generates Tiger artwork; other modules reference Tiger SVG/labels. New visual line (Biji) requires replacement before reuse (confirmed by `MODULE_ENGINE/START_HERE.md`).
- **W5 — Accessibility unvalidated (all).** No WCAG/print-readability/alt-text-equivalent checks recorded for any engine.
- **W6 — No interactive path (all).** All engines are print-only; BIJAK DNA's portfolio includes Interactive Modules / Digital Experiences / web app, currently unmet.

## 4. Retain / Repair / Extend / Integrate / Replace

| Engine | Decision | Rationale |
|---|---|---|
| E1 historical | **RETAIN (reference) + REPAIR selective** | Reuse math logic, question registries, validation methods; **replace** Tiger visuals; **do not run unchanged** (per `START_HERE.md`). |
| E2 Colony 02 | **RETAIN generators + REPAIR validation** | Parameterized RNG generators are useful; **add** an answer-registry/validator like E3; correct the QA overclaim. |
| E3 Colony 03 | **RETAIN + EXTEND** | Adopt its answer-registry+validator and 4M/CPA scaffolding as the **standard**; extend to Year 1–6 and other subjects. |
| E4 storefront | **INTEGRATE (candidate)** | Fold presentation into the unified pipeline's "commercial readiness" stage; standardize the interface. |

**Proposed unified engine (Phase 4):** one parameterized, curriculum-aware BIJAK engine with (a) pluggable visual system (Biji default, no Tiger), (b) mandatory answer-registry + validator applied to **all** authored and generated answers, (c) curriculum-alignment gate (exact KP2027/KSSR row audit), (d) accessibility checks, (e) print **and** interactive (HTML) emitters. All originals preserved immutable; new engine is a separate working copy.

## 5. Verification

All findings above are drawn from deposited source/metadata (file IDs cited). No engine was modified. The unified-engine proposal is validated in Phase 5 by a **standalone answer-validator prototype** run on sample authored content.

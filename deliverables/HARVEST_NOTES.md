# HARVEST NOTES — COL-12-BIJAK-FIRSTSTEP-001
Deposited 2026-11-28 · branch `arena/4d3777f2-honeycomb-uniting`

## What is in this folder
- `04_Source_And_Assets.zip` (sha256 33242b1f04243311…, full hash in `10_Asset_And_Build_Manifest.json` inside the zip) — complete source: Typst design system (`lib_kiki.typ`), three book sources, build/QA scripts, 13 fonts, 5 mascot PNGs, authoritative item registry (196 items), validation report, governance docs, and deliverables 05–14.

## Quick start for the next colony
1. Unzip; `pip install typst pypdf pymupdf pillow --break-system-packages`.
2. `python3 mission/source/build_all.py` → deterministic full rebuild (~40 s).
3. `python3 mission/source/qa_render.py` → full render QA + contact sheets.

## Known limitations (read before reuse)
- No SEALED claim (no independent Sentinel in runtime). Status: BUILD COMPLETE — PENDING COLONEL REVIEW.
- No educator/child testing; no print preflight; KSPK/KP2027 not examined.
- COL-10-BIJAK-FIRSTSTEP-001 deposit was EMPTY at entry gate → INSUFFICIENT EVIDENCE; no first-step content was inherited from it.
- Typst 0.15 API deltas are catalogued in `09_Defect_And_Limitation_Register.md` (B-1…B-20) — read before editing the .typ sources.

## Governance
- UHCP Ali–Abu / AMIE remain proposals only. UNIVERSAL_DNA Colonel is final authority. No writes were made to other colonies' folders.

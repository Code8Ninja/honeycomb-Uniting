# 11 · Inheritance Manifest
**Mission:** COL-12-BIJAK-FIRSTSTEP-001 · §9 — what was inherited, what was verified, what was rejected.

## 1. Acquired materials (from Hive `07_HARVEST_INBOX` inheritance folders)
All files downloaded to `mission/inheritance/` and hashed (see `ALL_ACQUIRED_SHA256.txt`, 20 files).

| Item | Origin colony | Status at entry gate | Disposition this mission |
|---|---|---|---|
| `bijak_answer_validator.py` (safe_eval arithmetic validator) | COL-03 lineage | executable, inspectable | **EXECUTED + REUSED** — the arithmetic core of the registry |
| TUALANG EXPERIMENT-001 sample pack (5 exercises + expected answers + validator config) | COL-10 | complete | **REPRODUCED** — validator run: 3 PASS / 1 FAIL (ex3 stated 7×8=54, true 56) / 1 MANUAL |
| FAIZ_PACK + SME23_PACK | COL-04/COL-05 | binaries not executable in sandbox | **DESIGN GUIDANCE ONLY** (entry gate G-3) — no binary reuse |
| COL-10-BIJAK-FIRSTSTEP-001 deposit | COL-10 | **EMPTY** | **INSUFFICIENT EVIDENCE** — no content inherited from it (G-2) |
| 13 fonts via @expo-google-fonts packages (fredoka-one, baloo-2, nunito) + DejaVu core | COL-06 lineage | npm registry fetch OK | **REUSED** — embedded (subsetted) in all three books |

## 2. Verified inheritance claims
| Claim | Verification performed | Verdict |
|---|---|---|
| safe_eval rejects non-arithmetic expressions | Executed against hostile inputs incl. `__import__`, names, call syntax | CONFIRMED |
| TUALANG experiment reproducibility | Re-ran validator on acquired samples | REPRODUCED (incl. the FAIL — honest reproduction) |
| Validator handles all 71 BIJAK arithmetic items | Ran on all expressions (ASCII-normalised; U+2212 rejected → normalized) | CONFIRMED |

## 3. Rejected / not-inherited
- COL-10 FIRSTSTEP deposit: empty → nothing to inherit; mission executed under Colonel directive instead.
- FAIZ/SME23 binaries: not executable → treated as guidance, never executed or embedded.
- UHCP Ali–Abu / AMIE framework: proposals only (per inherited notes) — not applied as if adopted.

## 4. Chain-of-custody notes
- Every inherited file hashed at download (`ALL_ACQUIRED_SHA256.txt`); validator sha256 `2c274939f0030c13a785fe17cb34a020679d4fb5f9e7a3bef898a605d0a9bd15`.
- Inherited validator executed from `mission/inheritance/tools/` unchanged; wrapper code in `mission/source/build_registry.py` / `validate_registry.py` only normalises unicode minus and formats output.
- No other colonies' folders were written; deposit target `07_HARVEST_INBOX/COL-12-BIJAK-FIRSTSTEP-001` only.

# 09 · Defect and Limitation Register
**Mission:** COL-12-BIJAK-FIRSTSTEP-001 · §12A build-regression register derived from historical audit/failure evidence + this build's actual failures.

## A. Historical-evidence defects (recurrence measured this build)
| ID | Source | Defect | Disposition | Recurrence this build |
|---|---|---|---|---|
| H-1 | TUALANG EXPERIMENT-001 | Sample exercise ex3 stated 7×8=54 (fabricated answer) | CONFIRMED pattern risk → countered: ALL answers computed via inherited safe_eval | 0 (71/71 PASS) |
| H-2 | TUALANG validator design | Answers must not be evaluated with eval()/exec() | CONFIRMED (design principle) → safe_eval only | 0 |
| H-3 | COL-02 automation findings | Manual content duplication drifts from source | CONFIRMED risk → answer book GENERATED from registry, never hand-written | 0 |
| H-4 | BIJAK/TUALANG guidance | Unintentional answer leakage on pupil pages | CONFIRMED risk → leak scan; found & fixed adult-note leaks during build (see B-12) | 1 → RESOLVED |
| H-5 | FAIZ/SME23 binaries | Not executable in sandbox (entry gate G-3) | CONFIRMED limitation → used as design guidance only | n/a |
| H-6 | COL-10 FIRSTSTEP deposit | Empty deposit folder (entry gate G-2) | INSUFFICIENT EVIDENCE recorded; no inherited content assumed | n/a |

## B. Defects actually hit during this build (all RESOLVED)
| ID | Defect | Root cause | Fix | Re-verified |
|---|---|---|---|---|
| B-1 | `place(width:/height:)` rejected | Typst 0.15 removed place sizing | fixed dims / box wrappers | PASS |
| B-2 | `polygon(vertices:)` rejected | 0.15 uses variadic positional points (+spread) | transform script, `..points` | PASS |
| B-3 | Multi-child `place(...)` rejected | 0.15 place takes ONE body | wrapped children in `{ }` code blocks (obj builders, moon box) | PASS |
| B-4 | `range(a,b,step)` rejected | `step` must be named in 0.15 | `step: 2` | PASS |
| B-5 | `n.type()` rejected | no `.type()` method; global `type()` | rewritten | PASS |
| B-6 | `top/left/right` param names shadow alignment constants | identifier shadowing inside bondhouse | renamed tv/lv/rv | PASS |
| B-7 | `eq()` dropped `none` (blank answer boxes missing!) | `.pos()` filters none | explicit `p == none → eqbox()` branch | PASS (visual p36) |
| B-8 | Consecutive `txt()` fused into one paragraph | code-block adjacent calls share a par | `txt` returns `par(...)` | PASS (visual p2) |
| B-9 | Cover/frames overflowed content box | 0.15 place anchors to content origin, not page corner | recomputed rect dims; dedicated cover page; padded frame body | PASS (visual p1) |
| B-10 | Images blocked ("escape project root") | typst compile root = source dir | assets_local/ copies (originals untouched) | PASS |
| B-11 | `★` glyph missing | glyph coverage | replaced with `•` | PASS |
| B-12 | Adult notes leaked answers (pre-v1 plan defect caught in self-review before compile) | draft design | removed/relocated to answer book | PASS (leak scan) |
| B-13 | U7-A7 make-10 loop broken (identical branches, mis-paired houses) — pre-v1 plan defect caught before compile | draft design | rewritten: 6 distinct houses (1+9…6+4) | PASS (visual + registry) |
| B-14 | Bare `txt(...)` in markup contexts printed raw code (guide) | markup vs code mode confusion | `#txt(` at line-start/after-`[` in markup only | PASS (raw-code scan) |
| B-15 | Missing `aline` call prefix printed literal on p22 | same class as B-14 | `#aline(100%)` | PASS |
| B-16 | Guide "Tafsiran skor" cells overlapped | grid row auto-height | restructured to stacked coloured rows | PASS (visual) |
| B-17 | Continuation pages of answer/guide lacked frame | out-of-flow pf decorations only draw on opener page | static `pageframe` background for adult books; pupil frame kept in-flow (every pupil page opens a unit block) | PASS (visual p10/p14) |
| B-18 | Typo "terlisu"/"sesuau"/"menafsir" | human | corrected | PASS |
| B-19 | U1-B instruction said WARNA for a circle task | label mismatch | PADAN/WARNA labels audited | PASS |
| B-20 | `calc.div` missing in 0.15 | API | arithmetic `/` + ceil | PASS |

## C. Limitations (open, not defects)
- L-1 No independent Sentinel in runtime → no SEALED claim anywhere.
- L-2 No educator/child review (see QA M-1, NOT TESTED).
- L-3 Print preflight not performed (see QA NOT TESTED).
- L-4 KSPK/KP2027 not examined → no alignment claims to them.
- L-5 Pupil-book answer boxes rely on visual inspection for placement; no automated ink-geometry check (manual review performed instead).

# BIJAK Module Engine — recovered source baseline

Original source: BIJAK_MATEMATIK_PENUH_DAN_SUMBER.zip (24 November 2026).

Colony 01: reuse mathematical logic, question registries, publishing pipeline, templates and validation methods. Keep historical_source immutable. Create a separate working copy. This is a multiplication-focused production engine, not evidence of a fully unified 4M engine.

Do not run the historical pipeline unchanged for new production: build_benchmark.py embeds and generates Tiger artwork; other modules reference the Tiger SVG and labels. Replace these with the new visual system from https://colony-1.vercel.app/ in the working copy. Inspect template branding as well. Font binaries are not bundled; install DejaVu Sans via the environment and verify the font lookup. Dependencies include Python, ReportLab, svglib, PyMuPDF and Pillow; inspect imports and configure before running.

Original build instructions: python source/build_all.py; python source/validate_full.py. Historical QA JSON is baseline evidence, not proof of a new build. Rerun tests after changes, inspect layouts, verify answers and record new evidence before sealing.

No Google Drive upload or runtime testing is implied by this package.

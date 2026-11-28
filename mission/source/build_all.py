#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_all.py — COL-12-BIJAK-FIRSTSTEP-001 build orchestrator.

Deterministic pipeline:
  1. compile pupil book (pass 1) -> query metadata anchors
     -> mission/qa/item_page_map.json + mission/source/pages.json
  2. compile pupil book (pass 2) -> TOC page numbers resolved
  3. verify page-map stability between passes
  4. build_registry.py    -> mission/qa/item_registry.json
     (every arithmetic answer computed through the INHERITED safe_eval)
  5. validate_registry.py -> independent re-validation (imports the same
     inherited validator separately)
  6. compile answer book  (reads item_registry snapshot)
  7. compile parent/teacher guide (reads pages.json)
  8. write deliverables 01-03 + mission/qa/build_manifest.json
"""
import json
import os
import subprocess
import sys
import hashlib
import datetime

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = HERE
ROOT = os.path.dirname(os.path.dirname(HERE))  # repo root (honeycomb-Uniting)
FONTS = os.path.join(ROOT, "mission", "assets", "fonts")
QA = os.path.join(ROOT, "mission", "qa")
DELIV = os.path.join(ROOT, "deliverables")
os.makedirs(QA, exist_ok=True)
os.makedirs(DELIV, exist_ok=True)
os.makedirs(os.path.join(SRC, "out"), exist_ok=True)

import typst  # noqa: E402

BOOKS = [
    ("book_pupil.typ", "01_BIJAK_FirstStep_Pupil_Book.pdf"),
    ("book_answers.typ", "02_BIJAK_FirstStep_Answer_Book.pdf"),
    ("book_guide.typ", "03_BIJAK_FirstStep_Parent_Teacher_Guide.pdf"),
]

PAGE_KEYS = ["U1", "U2", "U3", "U4", "U5", "U6", "U7", "U8", "U9",
             "ULK", "ASS", "CH", "CUT", "STAR", "CERT", "WELCOME"]


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 16), b""):
            h.update(chunk)
    return h.hexdigest()


def compile_book(src, out_pdf):
    doc, warns = typst.compile_with_warnings(os.path.join(SRC, src), font_paths=[FONTS])
    warn_list = [str(w) for w in warns]
    with open(os.path.join(SRC, "out", out_pdf), "wb") as f:
        f.write(doc)
    import pypdf, io
    return len(pypdf.PdfReader(io.BytesIO(doc)).pages), warn_list


def query_metadata(src):
    res = typst.query(os.path.join(SRC, src), "metadata", font_paths=[FONTS])
    data = json.loads(res)
    items, pageofs = {}, {}
    for el in data:
        v = el.get("value", {})
        if "item" in v:
            if v["item"] in items:
                raise SystemExit("DUPLICATE ANCHOR: %s" % v["item"])
            items[v["item"]] = v["page"]
        elif "pageof" in v:
            pageofs[v["pageof"]] = v["page"]
    return items, pageofs


def main():
    t0 = datetime.datetime.utcnow()
    log = []

    # default page map so first compile resolves json()
    pages_json = os.path.join(SRC, "pages.json")
    if not os.path.exists(pages_json):
        json.dump({k: 0 for k in PAGE_KEYS}, open(pages_json, "w"))

    # 1. pupil pass 1
    n, warns = compile_book("book_pupil.typ", "01_BIJAK_FirstStep_Pupil_Book.pdf")
    log.append(("pupil pass1", {"pages": n, "warnings": warns}))
    items, pageofs = query_metadata("book_pupil.typ")
    json.dump(items, open(os.path.join(QA, "item_page_map.json"), "w"), indent=1)
    json.dump(pageofs, open(pages_json, "w"), indent=1)

    # 2. pupil pass 2 (TOC resolved)
    n, warns2 = compile_book("book_pupil.typ", "01_BIJAK_FirstStep_Pupil_Book.pdf")
    items2, pageofs2 = query_metadata("book_pupil.typ")
    if items != items2 or pageofs != pageofs2:
        # one more settling pass
        n, warns2 = compile_book("book_pupil.typ", "01_BIJAK_FirstStep_Pupil_Book.pdf")
        items2, pageofs2 = query_metadata("book_pupil.typ")
        json.dump(pageofs2, open(pages_json, "w"), indent=1)
        n, warns2 = compile_book("book_pupil.typ", "01_BIJAK_FirstStep_Pupil_Book.pdf")
        items3, pageofs3 = query_metadata("book_pupil.typ")
        if items2 != items3 or pageofs2 != pageofs3:
            raise SystemExit("PAGE MAP UNSTABLE between passes")
    log.append(("pupil pass2", {"pages": n, "warnings": warns2}))
    json.dump(items2, open(os.path.join(QA, "item_page_map.json"), "w"), indent=1)

    # 3+4. registry + validation
    subprocess.run([sys.executable, os.path.join(SRC, "build_registry.py")], check=True)
    subprocess.run([sys.executable, os.path.join(SRC, "validate_registry.py")], check=True)

    # 6+7. answers + guide
    import shutil
    shutil.copy(os.path.join(QA, "item_registry.json"), os.path.join(SRC, "item_registry_local.json"))
    for src, out in BOOKS[1:]:
        n, w = compile_book(src, out)
        log.append((src, {"pages": n, "warnings": w}))

    # 8. move to deliverables + hashes
    manifest = {"mission": "COL-12-BIJAK-FIRSTSTEP-001",
                "built_utc": t0.isoformat() + "Z",
                "files": {}}
    for src, out in BOOKS:
        srcp = os.path.join(SRC, "out", out)
        dstp = os.path.join(DELIV, out)
        os.replace(srcp, dstp)
        manifest["files"][out] = {"sha256": sha256(dstp), "bytes": os.path.getsize(dstp)}
    with open(os.path.join(QA, "build_manifest.json"), "w") as f:
        json.dump(manifest, f, indent=1)

    for entry in log:
        print(entry)
    print("BUILD OK — pupil %s pages, answers, guide" % n)


if __name__ == "__main__":
    main()

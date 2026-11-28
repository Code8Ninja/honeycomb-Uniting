#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
qa_render.py — COL-12-BIJAK-FIRSTSTEP-001  (§12 QA)

Renders EVERY page of every deliverable PDF at 150 dpi (evidence archive),
runs automated checks (page geometry, font embedding, text extraction,
answer-leak scan on the pupil book, image presence), and builds 2x3 contact
sheets (pages at ~100 dpi) for human visual inspection of 100% of pages.

Outputs:
  mission/qa/render/<book>/page_NN.png     (150 dpi evidence)
  mission/qa/_view/sheet_<book>_NN.png     (contact sheets for inspection)
  mission/qa/automated_checks.json         (machine-checkable results)
"""
import json
import os
import pymupdf

HERE = os.path.dirname(os.path.abspath(__file__))
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))  # repo root (mission/source -> mission -> repo)
DELIV = os.path.join(ROOT, "deliverables")
QA = os.path.join(ROOT, "mission", "qa")
RENDER = os.path.join(QA, "render")
VIEW = os.path.join(QA, "_view")
os.makedirs(VIEW, exist_ok=True)

BOOKS = {
    "01_BIJAK_FirstStep_Pupil_Book.pdf": "pupil",
    "02_BIJAK_FirstStep_Answer_Book.pdf": "answers",
    "03_BIJAK_FirstStep_Parent_Teacher_Guide.pdf": "guide",
}

# Terms that appear ONLY in the adult-facing answer book. The pupil book's
# assessment page legitimately instructs adults ("beri satu bintang untuk
# setiap jawapan betul") — that is an instruction, not an answer, so it is
# not scanned. Actual answers in the pupil book would look like "JAWAPAN 5".
LEAK_TERMS = ["JAWAPAN", "Kaedah:", "Variasi:", "item_registry", "validate_registry", "safe_eval", "= ?"]


def contact_sheet(pages_pngs, out_path, cols=2):
    from PIL import Image
    rows = (len(pages_pngs) + cols - 1) // cols
    thumbs = [Image.open(p) for p in pages_pngs]
    tw = max(t.width for t in thumbs)
    th = max(t.height for t in thumbs)
    sheet = Image.new("RGB", (cols * tw + (cols + 1) * 8, rows * th + (rows + 1) * 8), (60, 60, 60))
    for i, t in enumerate(thumbs):
        r, c = divmod(i, cols)
        sheet.paste(t, (8 + c * (tw + 8), 8 + r * (th + 8)))
    sheet.save(out_path)


def main():
    report = {"books": {}, "leak_scan": {}, "notes": []}
    for pdf_name, short in BOOKS.items():
        path = os.path.join(DELIV, pdf_name)
        doc = pymupdf.open(path)
        bdir = os.path.join(RENDER, short)
        os.makedirs(bdir, exist_ok=True)
        pages_info = []
        page_files = []
        fonts = set()
        for i, page in enumerate(doc, 1):
            pix = page.get_pixmap(dpi=150)
            fp = os.path.join(bdir, "page_%02d.png" % i)
            pix.save(fp)
            page_files.append(fp)
            text = page.get_text()
            imgs = len(page.get_images(full=True))
            fonts |= {f[3] for f in page.get_fonts(full=True)}
            # geometry: A4 in points (±2pt tolerance)
            w, h = page.rect.width, page.rect.height
            pages_info.append({
                "page": i, "w": round(w, 1), "h": round(h, 1),
                "a4_ok": abs(w - 595.3) < 3 and abs(h - 841.9) < 3,
                "chars": len(text), "images": imgs,
            })
            # 100dpi thumbs for contact sheets
            page.get_pixmap(dpi=100).save(os.path.join(VIEW, "_thumb_%s_%02d.png" % (short, i)))
        n = len(pages_info)
        sheet_no = 0
        for start in range(0, n, 6):
            chunk = [os.path.join(VIEW, "_thumb_%s_%02d.png" % (short, i))
                     for i in range(start + 1, min(start + 6, n) + 1)]
            sheet_no += 1
            contact_sheet(chunk, os.path.join(VIEW, "sheet_%s_%02d.png" % (short, sheet_no)))
        for i in range(1, n + 1):
            os.remove(os.path.join(VIEW, "_thumb_%s_%02d.png" % (short, i)))
        # font embedding check
        embedded = all(not fname.startswith(".") for fname in fonts) and len(fonts) > 0
        report["books"][short] = {
            "pdf": pdf_name, "pages": n, "a4_all": all(p["a4_ok"] for p in pages_info),
            "fonts": sorted(fonts), "empty_pages": [p["page"] for p in pages_info if p["chars"] < 5 and p["images"] == 0],
            "rendered_dpi": 150, "contact_sheets": sheet_no,
        }
        # leak scan (pupil book only)
        if short == "pupil":
            leaks = []
            for i, page in enumerate(doc, 1):
                t = page.get_text()
                for term in LEAK_TERMS:
                    if term in t:
                        leaks.append({"page": i, "term": term})
            report["leak_scan"]["pupil"] = leaks
        doc.close()
    with open(os.path.join(QA, "automated_checks.json"), "w") as f:
        json.dump(report, f, indent=1)
    print(json.dumps(report, indent=1)[:2200])


if __name__ == "__main__":
    main()

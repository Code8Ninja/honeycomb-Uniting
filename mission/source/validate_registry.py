#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
validate_registry.py — COL-12-BIJAK-FIRSTSTEP-001 (independent re-validation)

Imports safe_eval from the INHERITED Colony-03/TUALANG validator and
re-computes every arithmetic answer in item_registry.json, comparing with
the stored value. This is a deliberate second computation path: build and
validation load the inherited module separately and re-check every item.

Output: mission/qa/registry_validation.json  (status per item + summary)
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
QA = os.path.join(ROOT, "qa")
TOOLS = os.path.join(ROOT, "inheritance", "tools")

sys.path.insert(0, TOOLS)
from bijak_answer_validator import safe_eval  # noqa: E402


def main():
    reg = json.load(open(os.path.join(QA, "item_registry.json")))
    results = []
    fails = 0
    for e in reg["items"]:
        if e["type"] == "A":
            recomputed = safe_eval(e["expr"])
            ok = (recomputed == e["answer"])
            if not ok:
                fails += 1
            results.append({"id": e["id"], "expr": e["expr"],
                            "stored": e["answer"], "recomputed": recomputed,
                            "status": "PASS" if ok else "FAIL"})
        else:
            results.append({"id": e["id"], "status": "N/A-NO-ARITHMETIC",
                            "note": e["type"]})
    summary = {
        "mission": "COL-12-BIJAK-FIRSTSTEP-001",
        "validator": "inherited bijak_answer_validator.safe_eval (re-imported independently)",
        "arithmetic_items": sum(1 for e in reg["items"] if e["type"] == "A"),
        "fails": fails,
        "status": "PASS" if fails == 0 else "FAIL",
        "results": results,
    }
    with open(os.path.join(QA, "registry_validation.json"), "w") as f:
        json.dump(summary, f, indent=1, ensure_ascii=False)
    print("validation status: %s | arithmetic: %d | fails: %d"
          % (summary["status"], summary["arithmetic_items"], fails))


if __name__ == "__main__":
    main()

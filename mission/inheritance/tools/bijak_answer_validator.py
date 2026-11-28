#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
bijak_answer_validator.py  --  Cross-engine answer-registry validator (Phase 5 prototype)

Purpose
--------
Demonstrate the *mathematical-validation* gate proposed in
COL-03-TUALANG-BIJAK-001-PROPOSALS-001 (stage 4 / E-VALIDATE). The gate must
verify EVERY authored AND generated answer, not only RNG-expanded practice sets.

Safety
------
Answers are evaluated with an AST-based arithmetic evaluator. NO eval()/exec() is
used (consistent with the FAIZ-002/003 security hardening in TEST_RESULTS.md).
Only numeric arithmetic expressions are accepted; anything else is flagged for
manual review rather than silently passed.

Usage
------
    python3 bijak_answer_validator.py sample_exercises.json
    python3 bijak_answer_validator.py <content_module.json>

Output
------
Prints a human-readable report and writes bijak_validation_report.json.
Exit code 0 if all arithmetic answers match; 1 if any mismatch/error.
"""
import ast
import json
import sys
import os


ALLOWED_BINOPS = (ast.Add, ast.Sub, ast.Mult, ast.Div)
ALLOWED_CMPOPS = (ast.Lt, ast.LtE, ast.Gt, ast.GtE, ast.Eq, ast.NotEq)


class UnsafeExpression(Exception):
    pass


def _eval_node(node):
    if isinstance(node, ast.Expression):
        return _eval_node(node.body)
    if isinstance(node, ast.Constant):  # numbers
        if isinstance(node.value, (int, float)) and not isinstance(node.value, bool):
            return node.value
        raise UnsafeExpression("non-numeric constant")
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.UAdd, ast.USub)):
        return +_eval_node(node.operand) if isinstance(node.op, ast.UAdd) else -_eval_node(node.operand)
    if isinstance(node, ast.BinOp) and isinstance(node.op, ALLOWED_BINOPS):
        left = _eval_node(node.left)
        right = _eval_node(node.right)
        if isinstance(node.op, ast.Add):
            return left + right
        if isinstance(node.op, ast.Sub):
            return left - right
        if isinstance(node.op, ast.Mult):
            return left * right
        if isinstance(node.op, ast.Div):
            if right == 0:
                raise ZeroDivisionError("division by zero")
            return left / right
    if isinstance(node, ast.Compare) and len(node.ops) == 1 and isinstance(node.ops[0], ALLOWED_CMPOPS):
        left = _eval_node(node.left)
        right = _eval_node(node.comparators[0])
        op = node.ops[0]
        if isinstance(op, ast.Lt):
            return left < right
        if isinstance(op, ast.LtE):
            return left <= right
        if isinstance(op, ast.Gt):
            return left > right
        if isinstance(op, ast.GtE):
            return left >= right
        if isinstance(op, ast.Eq):
            return left == right
        return left != right
    raise UnsafeExpression("disallowed syntax")


def safe_eval(expr: str):
    tree = ast.parse(str(expr).strip(), mode="eval")
    return _eval_node(tree)


def normalize(value):
    """Compare 4 and 4.0 as equal; keep fractions readable."""
    if isinstance(value, float) and value.is_integer():
        return int(value)
    return value


def validate(exercises):
    results = []
    for ex in exercises:
        ex_id = ex.get("id", "?")
        q = ex.get("q")
        ans = ex.get("ans")
        etype = ex.get("type", "arithmetic")
        rec = {"id": ex_id, "q": q, "stated_ans": ans, "type": etype}
        if etype != "arithmetic":
            rec["status"] = "needs_manual_review"
            rec["reason"] = "non-arithmetic answer; human check required"
            results.append(rec)
            continue
        try:
            computed = safe_eval(q)
            computed_n = normalize(computed)
            stated_n = normalize(ans) if not isinstance(ans, str) else ans
            if computed_n == stated_n:
                rec["computed"] = computed_n
                rec["status"] = "pass"
            else:
                rec["computed"] = computed_n
                rec["status"] = "FAIL"
                rec["reason"] = f"stated {stated_n!r} != computed {computed_n!r}"
        except (UnsafeExpression, ZeroDivisionError, SyntaxError, ValueError, TypeError) as e:
            rec["status"] = "FAIL"
            rec["reason"] = f"could not verify: {type(e).__name__}: {e}"
        results.append(rec)
    return results


def summarize(results):
    passed = sum(1 for r in results if r["status"] == "pass")
    failed = sum(1 for r in results if r["status"] == "FAIL")
    manual = sum(1 for r in results if r["status"] == "needs_manual_review")
    return {"total": len(results), "passed": passed, "failed": failed, "needs_manual_review": manual}


def main():
    if len(sys.argv) < 2:
        print("usage: python3 bijak_answer_validator.py <content_module.json>")
        return 2
    path = sys.argv[1]
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)
    exercises = data if isinstance(data, list) else data.get("exercises", [])
    results = validate(exercises)
    summary = summarize(results)
    out = {"summary": summary, "results": results,
           "validator": "bijak_answer_validator.py", "gate": "mathematical_validation_stage4"}
    here = os.path.dirname(os.path.abspath(__file__))
    report_path = os.path.join(here, "bijak_validation_report.json")
    with open(report_path, "w", encoding="utf-8") as f:
        json.dump(out, f, indent=2, ensure_ascii=False)
    print("=== BIJAK Answer Validation ===")
    for r in results:
        marker = {"pass": "PASS", "FAIL": "FAIL", "needs_manual_review": "MANUAL"}[r["status"]]
        extra = ""
        if r["status"] == "FAIL":
            extra = f"  -> {r.get('reason','')}"
        print(f"[{marker}] {r['id']}: q={r['q']!r} ans={r['stated_ans']!r}{extra}")
    print(f"\nSummary: {summary['passed']} pass / {summary['failed']} fail / "
          f"{summary['needs_manual_review']} manual  (total {summary['total']})")
    print(f"Report written: {report_path}")
    return 1 if summary["failed"] else 0


if __name__ == "__main__":
    sys.exit(main())

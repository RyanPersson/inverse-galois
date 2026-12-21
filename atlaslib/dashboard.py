"""Compile the offline, single-file explorer from the same evidence as the CLI."""

import json
from pathlib import Path

from .catalog import ROOT
from .verify import verify

PRIMES = [
    2,
    3,
    5,
    7,
    11,
    13,
    17,
    19,
    23,
    29,
    31,
    37,
    41,
    43,
    47,
    53,
    59,
    61,
    67,
    71,
    73,
    79,
    83,
    89,
    97,
]


def render(db):
    verify(db)
    groups = {}

    def add(row):
        key = row["group"]
        # Decimal strings preserve orders above JavaScript's exact integer limit.
        groups[key] = {
            "order": f"{row['size']:,}",
            "p": row["p"],
            "f": row["f"],
            "status": row["status"],
            "aliases": row["aliases"],
            "evidence": [[r["id"], r["via"]] for r in row["evidence"]],
        }
        return key

    simple = []
    historical = []
    for row in db.simple():
        simple.append(add(row))
        if row["size"] <= db.snapshot["historical_bound"]:
            historical.append(row["group"])
    for key in db.sporadic:
        add(db.status(key))
    for item in db.snapshot["watch"]:
        add(db.status(item["group"]))
    matrices = {}
    for kind in ["PSL", "SL"]:
        matrices[kind] = [
            [add(db.status(f"{kind} 2 {p}^{f}")) for f in range(1, 11)] for p in PRIMES
        ]
    bundle = {
        "groups": groups,
        "simple": simple,
        "historicalSimple": historical,
        "sporadic": list(db.sporadic),
        "matrices": matrices,
        "primes": PRIMES,
        "rules": {r["id"]: r for r in db.rows},
        "refs": db.references,
        "families": {
            k: dict(v, ids=[r["id"] for r in db.family(k)["results"]])
            for k, v in db.families.items()
        },
        "meta": db.snapshot,
    }
    data = json.dumps(bundle, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
    template = (ROOT / "dashboard" / "template.html").read_text(encoding="utf-8")
    return template.replace("/*DATA*/", data)


def generate(db, check=False):
    output = Path(ROOT, "dashboard", "index.html")
    content = render(db)
    if check:
        if not output.exists() or output.read_text(encoding="utf-8") != content:
            raise ValueError("stale dashboard, run ./atlas dashboard")
        print("Dashboard is current.")
    else:
        output.write_text(content, encoding="utf-8")
        print("Wrote dashboard/index.html")

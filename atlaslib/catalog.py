"""Match explicit theorems and keep quantified background out of point queries."""

import json
from pathlib import Path

from .groups import SIMPLE_BOUND, equivalents, parse, simple_keys

ROOT = Path(__file__).resolve().parents[1]


def unique(pairs):
    data = {}
    for k, v in pairs:
        if k in data:
            raise ValueError(f"duplicate JSON key {k}")
        data[k] = v
    return data


def read(name):
    return json.loads(
        (ROOT / "data" / (name + ".json")).read_text(encoding="utf-8"), object_pairs_hook=unique
    )


def nonsquare(a, p):
    if p == 2:
        return a % 8 in (3, 5)
    return pow(a, (p - 1) // 2, p) == p - 1


def satisfies(x, condition):
    if x is None:
        return False
    if isinstance(condition, int):
        return x == condition
    if isinstance(condition, list):
        return x in condition
    if not condition or condition.keys() - {
        "min",
        "max",
        "multiple",
        "mod",
        "residues",
        "except",
        "nonresidue",
    }:
        raise ValueError(f"invalid condition {condition}")
    if not condition.get("min", x) <= x <= condition.get("max", x):
        return False
    if x % condition.get("multiple", 1):
        return False
    if "mod" in condition:
        if ("residues" in condition) == ("except" in condition):
            raise ValueError("specify exactly one residue list")
        r = x % condition["mod"]
        if r in condition.get("except", []) or r not in condition.get("residues", [r]):
            return False
    elif "residues" in condition or "except" in condition:
        raise ValueError("residues need a modulus")
    return "nonresidue" not in condition or any(nonsquare(a, x) for a in condition["nonresidue"])


def matches(row, group):
    if "when" not in row or row["family"] not in ("all", group.family):
        return False
    params = group.params
    return all(satisfies(params[k], cond) for k, cond in row["when"].items())


class Atlas:
    def __init__(self):
        self.data = {
            k: read(k) for k in ("families", "references", "results", "snapshot", "sporadic", "m23")
        }
        self.families = self.data["families"]
        self.references = self.data["references"]
        self.rows = self.data["results"]
        self.snapshot = self.data["snapshot"]
        self.sporadic = self.data["sporadic"]

    def parse(self, query):
        return parse(query, self.families, self.sporadic)

    def aliases(self, g):
        seen = {g.key: g}
        queue = [g]
        for current in queue:
            for key in equivalents(current):
                other = self.parse(key)
                if other.key not in seen:
                    if other.size != g.size:
                        raise ValueError(f"inconsistent isomorphism with {key}")
                    seen[other.key] = other
                    queue.append(other)
        return seen

    def status(self, query):
        g = self.parse(query)
        aliases = self.aliases(g)
        targets = [
            (a, "direct" if k == g.key else f"isomorphic to {k}") for k, a in aliases.items()
        ]
        if self.families[g.family]["kind"] == "solvable":
            if g.family == "cyclic":
                targets.append((self.parse("abelian"), "cyclic groups are abelian"))
            if g.family != "solvable":
                targets.append((self.parse("solvable"), "subclass of finite solvable groups"))
        # Only the ordinary conclusion is transported through this quotient.
        for a in aliases.values():
            if a.family == "PSL" and f"SL {a.d} {a.q}" not in aliases:
                cover = self.parse(f"SL {a.d} {a.p}^{a.f}")
                targets.append((cover, f"central quotient of {cover.key} onto {a.key}"))
        hits = {}
        for a, reason in targets:
            for row in self.rows:
                if row["id"] not in hits and matches(row, a):
                    hits[row["id"]] = reason
        ranking = ["established", "reported", "conditional"]
        evidence = [r for r in self.rows if r["id"] in hits]
        best = next((s for s in ranking if any(r["math"] == s for r in evidence)), "unknown")
        ids = self.snapshot["smallgroups"]
        return {
            "group": g.key,
            "size": g.size,
            "p": g.p,
            "f": g.f,
            "dimension": g.d,
            "status": best,
            "aliases": list(aliases)[1:],
            "smallgroup": next((ids[a] for a in aliases if a in ids), None),
            "evidence": [
                dict(
                    r,
                    via=hits[r["id"]],
                    conclusions=["ordinary"]
                    if hits[r["id"]].startswith("central quotient")
                    else r["properties"],
                )
                for r in evidence
            ],
        }

    def simple(self, bound=SIMPLE_BOUND):
        keys = [*simple_keys(bound), *self.sporadic]
        groups = [self.parse(k) for k in keys]
        return [self.status(g.key) for g in sorted(groups, key=lambda g: g.size) if g.size <= bound]

    def family(self, key, dimension=None):
        if key.lower() == "suzuki":
            key = "Sz"
        key = next((k for k in self.families if k.lower() == key.lower()), None)
        if not key:
            raise ValueError("unknown family")
        included = {key}
        if self.families[key]["kind"] == "solvable":
            included.add("solvable")
            if key == "cyclic":
                included.add("abelian")
        rows = [r for r in self.rows if r["family"] in included]
        if dimension is not None:
            rows = [
                r
                for r in rows
                if "when" not in r or satisfies(dimension, r["when"].get("d", dimension))
            ]
        return dict(key=key, **self.families[key], results=rows)

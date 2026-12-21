"""Schema and cross-file checks. A database check does not prove the cited theorems."""

from datetime import date
from urllib.parse import urlsplit

from .catalog import read


def require(ok, message):
    if not ok:
        raise ValueError(message)


def verify(atlas):
    try:
        from jsonschema import Draft202012Validator, FormatChecker
    except ImportError as exc:
        raise ValueError("install requirements-dev.txt for schema validation") from exc
    schema = read("schema")
    Draft202012Validator.check_schema(schema)
    validator = Draft202012Validator(schema, format_checker=FormatChecker())
    first = next(validator.iter_errors(atlas.data), None)
    if first:
        raise ValueError(f"{first.json_path} — {first.message}")
    for key, ref in atlas.references.items():
        u = urlsplit(ref["url"])
        require(u.hostname and not u.username and not u.password, f"invalid source URL {key}")
    ids = set()
    families = atlas.families
    for r in atlas.rows:
        i, family = r["id"], r["family"]
        require(i not in ids, f"duplicate result {i}")
        ids.add(i)
        require(family in families or family == "all", f"{i} — missing family")
        for ref in [r["source"], *r.get("see_also", [])]:
            require(ref in atlas.references, f"{i} — missing source {ref}")
        if r["lean"].startswith("external"):
            require(r.get("lean_source") in atlas.references, f"{i} — missing Lean reference")
        else:
            require("lean_source" not in r, f"{i} — unexpected external Lean reference")
        if r["lean"] == "GaloisAtlas.realizable_abelian":
            require(family == "abelian", f"{i} — abelian proof needs an abelian target")
        if r["computation"] == "local-factorizations":
            require(i == atlas.data["m23"]["result"], f"{i} — no polynomial check for this record")
        if r["computation"] == "hecke-83":
            require(
                i == "level-83"
                and family == "PSL"
                and r.get("when") == {"d": 2, "q": 729}
                and r["properties"] == ["ordinary"],
                f"{i} — level 83 checks only the ordinary PSL₂(729) argument",
            )
        if r["computation"] == "sl17-arithmetic":
            require(
                {"psl17-real": "PSL", "sl17-lift": "SL"}.get(i) == family
                and r.get("when") == {"d": 2, "q": 17},
                f"{i} — arithmetic check applies only to the degree-18 example",
            )
        if "date" in r:
            date.fromisoformat(r["date"] if len(r["date"]) == 10 else r["date"] + "-01")
            require(r["date"] <= atlas.snapshot["reviewed"], f"{i} — future entry")
        if "quantifiers" in r:
            variables = [q["bind"] for q in r["quantifiers"]]
            require(len(set(variables)) == len(variables), f"{i} — repeated variable")
            continue
        allowed = {"order"}
        kind = families.get(family, {}).get("kind")
        if kind in {"classical", "linear", "exceptional"}:
            allowed.update(("p", "q", "f"))
        if kind in {"classical", "linear", "degree"}:
            allowed.add("d")
        if family == "sporadic":
            allowed.add("name")
        require(r["when"].keys() <= allowed, f"{i} — invalid parameter")
        require(family != "all" or "order" in r["when"], f"{i} — missing order bound")
        for key, c in r["when"].items():
            if key == "name":
                require(set(c) <= atlas.sporadic.keys(), f"{i} — unknown sporadic")
            if isinstance(c, dict):
                require(c.get("max", float("inf")) >= c.get("min", 1), f"{i} — empty interval")
                require(key == "p" or "nonresidue" not in c, f"{i} — symbol needs prime")
                for a in c.get("residues", c.get("except", [])):
                    require(a < c["mod"], f"{i} — residue not reduced")
    poly = atlas.data["m23"]
    example = next((r for r in atlas.rows if r["id"] == poly["result"]), None)
    require(
        example is not None
        and example["family"] == "sporadic"
        and example.get("when") == {"name": ["M23"]}
        and "polynomial" in example["properties"]
        and poly["coefficients"][0] == 1,
        "the monic M23 example must refer to the corresponding polynomial result",
    )
    snap = atlas.snapshot
    require(snap["historical_source"] in atlas.references, "missing historical source")
    for w in snap["watch"]:
        require(w["source"] in atlas.references, "missing watch source")
        atlas.parse(w["group"])
    for k, (size, _) in snap["smallgroups"].items():
        require(atlas.parse(k).size == size, f"wrong SmallGroups order for {k}")
    require(len(atlas.sporadic) == 26, "expected 26 sporadics")
    lie = [x["type"] for x in families.values() if "type" in x]
    require(len(lie) == len(set(lie)) == 16, "expected 16 Lie types")
    simple = atlas.simple()
    historical = {g["group"] for g in simple if g["size"] <= snap["historical_bound"]}
    require(set(snap["historical"]) <= historical, "missing historical group")
    return f"{len(ids)} results, {len(atlas.references)} references, {len(simple)} simple groups"

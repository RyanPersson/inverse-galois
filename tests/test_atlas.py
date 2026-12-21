import json
import subprocess
import unittest
from collections import Counter

from atlaslib.catalog import ROOT, Atlas, nonsquare, satisfies, unique
from atlaslib.verify import verify


class TestAtlas(unittest.TestCase):
    def setUp(self):
        self.db = Atlas()

    def hits(self, key):
        return {r["id"] for r in self.db.status(key)["evidence"]}

    def test_schema(self):
        verify(self.db)
        for key, value in [
            ("source", "broken"),
            ("id", "shafarevich"),
            ("math", "proof"),
            ("computation", "local-factorizations"),
            ("computation", "sl17-arithmetic"),
            ("computation", "hecke-83"),
            ("lean", "GaloisAtlas.realizable_abelian"),
            ("lean", "external"),
            ("lean_source", "sl23-lean"),
            ("when", {"f": {"mod": 3}}),
            ("when", {"f": {"mod": 3, "residues": [3]}}),
            ("when", {"q": {"python": "pass"}}),
            ("when", {"d": 0}),
            ("quantifiers", [{"bind": "p", "kind": "exists"}]),
        ]:
            with self.subTest(key=key, value=value), self.assertRaises(ValueError):
                bad = Atlas()
                bad.rows[0][key] = value
                verify(bad)
        missing = Atlas()
        missing.rows.remove(next(r for r in missing.rows if r["id"] == "m23"))
        with self.assertRaises(ValueError):
            verify(missing)
        with self.assertRaises(ValueError):
            json.loads('{"a":1,"a":2}', object_pairs_hook=unique)

    def test_primes(self):
        self.assertIn("prime", self.hits("PSL 2 311"))
        self.assertNotIn("prime-regular", self.hits("PSL 2 311"))
        self.assertNotIn("prime", self.hits("PSL 2 3"))
        self.assertEqual(self.db.status("PSL 2 2")["status"], "established")
        self.assertEqual(self.db.status("PSL 2 49"), self.db.status("PSL 2 7^2"))
        self.assertNotIn("prime", self.hits("PSL 2 49"))
        self.assertNotIn("prime", self.hits("PSL 3 11"))

    def test_dimension_three(self):
        self.assertIn("dv3-sl", self.hits("SL 3 13"))
        self.assertNotIn("dv3-sl", self.hits("SL 3 193"))
        self.assertNotIn("dv3-sl", self.hits("SL 3 5"))
        self.assertIn("dv3-psl", self.hits("PSL 3 193"))
        self.assertNotIn("dv3-psl", self.hits("PSL 3 13^2"))
        self.assertIn("dv3-psu", self.hits("PSU 3 23"))
        self.assertNotIn("dv3-psu", self.hits("PSU 3 31"))
        self.assertIn("dv3-unitary-quotient", self.hits("PSU 3 31"))
        self.assertNotIn("dv3-unitary-quotient", self.hits("PSU 3 3"))
        hit = next(r for r in self.db.status("PSL 3 13")["evidence"] if r["id"] == "dv3-sl")
        self.assertEqual(hit["conclusions"], ["ordinary"])
        self.assertIn("restricted", hit["properties"])

    def test_symbols(self):
        self.assertFalse(nonsquare(7, 7))
        self.assertTrue(nonsquare(3, 2))
        self.assertFalse(nonsquare(7, 2))
        self.assertFalse(nonsquare(2, 2))
        self.assertIn("square-regular", self.hits("PSL 2 7^2"))
        self.assertIn("square-bound", self.hits("PSL 2 3267289^2"))
        self.assertNotIn("square-regular", self.hits("PSL 2 3267289^2"))
        self.assertNotIn("square-bound", self.hits("PSL 2 5000011^2"))
        self.assertIn("cube", self.hits("PSL 2 11^3"))
        self.assertNotIn("cube", self.hits("PSL 2 13^3"))
        self.assertIn("fourth-mod-17", self.hits("PSL 2 113^4"))
        self.assertNotIn("fourth-mod-5", self.hits("PSL 2 3^4"))

    def test_no_inference_from_quantifiers(self):
        for f in (1, 9, 77, 79, 127):
            for group in ("PSL", "SL"):
                self.assertEqual(self.db.status(f"{group} 2 2^{f}")["status"], "established")
        for k in ["PSL 2 2^78", "PSL 2 2^83", "PSL 2 7^8", "SL 2 17^2", "SL 2 13^2", "Sz 2^23"]:
            self.assertEqual(self.db.status(k)["status"], "unknown", k)
        self.assertIn("sz-table-31", self.hits("Suzuki 2^1971"))
        powers = [
            f for row in self.db.rows if row["id"].startswith("sz-table-") for f in row["when"]["f"]
        ]
        self.assertEqual(len(set(powers)), 22)
        self.assertEqual(self.db.status("Sz 32")["status"], "reported")
        self.assertEqual(self.db.status("Suz")["status"], "established")

    def test_distinct_and_isomorphic(self):
        for a, b in [
            ("PSL 2 7", "PSL 3 2"),
            ("SL 2 9", "2.A 6"),
            ("SL 2 16", "PSL 2 16"),
            ("PSp 4 5", "Omega 5 5"),
            ("PSU 4 2", "PSp 4 3"),
            ("A 8", "PSL 4 2"),
        ]:
            self.assertIn(b, self.db.status(a)["aliases"])
        self.assertNotIn("A 8", self.db.status("PSL 3 4")["aliases"])
        self.assertEqual(self.db.status("SL 2 13")["size"], 2184)
        self.assertEqual(self.db.status("SL 2 17")["size"], 4896)
        self.assertEqual(self.db.status("PSL 2 17")["status"], "established")
        self.assertIn("sl-lifts", self.hits("PSL 2 13"))
        self.assertNotIn("prime", self.hits("SL 2 13"))
        self.assertIn("mestre", self.hits("SL 2 9"))

    def test_sl17_evidence(self):
        cover = self.db.status("SL 2 17")
        self.assertEqual(cover["status"], "reported")
        rows = {r["id"]: r for r in cover["evidence"]}
        self.assertEqual(rows["sl17-tower"]["conclusions"], ["ordinary"])
        self.assertEqual(rows["sl17-tower"]["lean_source"], "sl17-lean")
        self.assertEqual(rows["sl17-twist"]["lean_source"], "sl17-audit")
        self.assertIn("totally-real", rows["sl17-twist"]["conclusions"])
        self.assertEqual(rows["sl17-lift"]["computation"], "sl17-arithmetic")
        self.assertEqual(rows["sl17-lift"]["lean"], "untracked")
        self.assertNotIn("psl17-real", rows)
        proj = {r["id"]: r for r in self.db.status("PSL 2 17")["evidence"]}
        self.assertEqual(
            proj["psl17-real"]["conclusions"], ["ordinary", "totally-real", "polynomial"]
        )
        self.assertEqual(proj["psl17-real"]["lean_source"], "sl17-audit")
        self.assertEqual(proj["sl17-twist"]["conclusions"], ["ordinary"])
        for group in ["SL 3 17", "SL 2 17^2", "PSL 2 17^2", "SL 2 19"]:
            self.assertFalse(self.hits(group) & {*rows, "psl17-real"})
        next(r for r in self.db.rows if r["id"] == "sl17-lift")["when"]["q"] = 19
        with self.assertRaises(ValueError):
            verify(self.db)

    def test_lean_scope(self):
        def row(group, key):
            return next(r for r in self.db.status(group)["evidence"] if r["id"] == key)

        self.assertEqual(self.db.status("SL 2 23")["status"], "reported")
        self.assertEqual(row("SL 2 23", "sl23-lift")["conclusions"], ["ordinary"])
        self.assertNotIn("psl23-real", self.hits("SL 2 23"))
        self.assertIn("totally-real", row("PSL 2 23", "psl23-real")["conclusions"])
        self.assertNotIn("sl23-lift", self.hits("SL 2 23^2"))
        self.assertNotIn("sl23-lift", self.hits("SL 3 23"))
        for group, cover in [("Sz 8", "sz8"), ("PSU 3 4", "u34")]:
            point = row(group, cover + "-specialization")
            self.assertEqual(point["lean"], "external-source")
            self.assertEqual(point["conclusions"], ["ordinary", "polynomial"])
            self.assertEqual(row(group, cover)["lean"], "untracked")
        for group, key in [
            ("PSL 3 8", "l38"),
            ("PSU 3 8", "u38-descent"),
            ("PSU 3 9", "u39-descent"),
        ]:
            self.assertEqual(row(group, key)["lean"], "external-partial")
        self.assertNotIn("sz8-specialization", self.hits("Sz 32"))
        self.assertNotIn("u34-specialization", self.hits("PSU 3 8"))
        self.assertNotIn("u38-descent", self.hits("PSU 4 8"))
        self.assertNotIn("u39-descent", self.hits("PSU 3 81"))

    def test_classification(self):
        data = self.db.simple(10**8)
        self.assertEqual(len(data), 161)
        self.assertEqual(len({r["size"] for r in data}), 160)
        self.assertEqual(Counter(g["status"] for g in data), {"reported": 7, "established": 154})
        self.assertEqual(
            [r["group"] for r in data if r["status"] == "reported"], self.db.snapshot["historical"]
        )
        self.assertEqual(len(self.db.simple(60)), 1)
        self.assertTrue(satisfies(671, {"max": 671}))
        self.assertFalse(satisfies(672, {"max": 671}))
        self.assertEqual(self.db.status("Tits")["size"], 17971200)
        self.assertEqual(self.db.status("3D4 2")["size"], 211341312)
        self.assertIn("orth-four", self.hits("POmega+ 8 311"))
        self.assertNotIn("orth-four", self.hits("POmega- 8 311"))
        self.assertNotIn("psl-four", self.hits("PSL 4 311"))
        self.assertIn("psu-four", self.hits("PSU 4 311"))
        self.assertIn("shafarevich", self.hits("nilpotent"))
        self.assertIn("abelian", self.hits("cyclic"))
        self.assertEqual(
            sum(self.db.status(k)["status"] == "established" for k in self.db.sporadic), 25
        )

    def test_billion(self):
        data = self.db.simple()
        self.assertEqual(len(data), 277)
        self.assertEqual(
            Counter(r["status"] for r in data), {"established": 266, "reported": 8, "unknown": 3}
        )
        self.assertEqual(
            [r["group"] for r in data if r["status"] == "unknown"],
            ["PSL 3 11", "PSU 3 13", "PSL 4 4"],
        )
        self.assertEqual(data[-1]["group"], "PSL 2 1259")
        self.assertEqual(self.hits("PSL 2 3^6"), {"level-83"})
        for key in ["SL 2 729", "PSL 2 3^7", "SL 2 25", "SL 2 29"]:
            self.assertEqual(self.db.status(key)["status"], "unknown")
        for sign in ("+", "-"):
            self.assertEqual(self.db.status(f"POmega{sign} 8 2")["status"], "established")
            self.assertEqual(self.db.status(f"POmega{sign} 8 4")["status"], "unknown")
        for key, q, rule in [
            ("3D4", 2, "triality-two"),
            ("G2", 4, "g2-four"),
            ("PSp 6", 3, "symplectic-six-three"),
            ("PSU 6", 2, "unitary-six-two"),
        ]:
            self.assertEqual([t for t in (2, 3, 4) if rule in self.hits(f"{key} {t}")], [q])

    def test_rigidity(self):
        self.assertIn("orth-square", self.hits("PSp 4 9"))
        self.assertNotIn("orth-square", self.hits("Omega 7 25"))
        self.assertNotIn("orth-square", self.hits("Omega 7 4"))
        for group, prime, rule in [("E6", 5, "e6-prime"), ("2E6", 13, "twisted-e6-prime")]:
            self.assertIn(rule, self.hits(f"{group} {prime}"))
            self.assertNotIn(rule, self.hits(f"{group} {prime}^2"))
            self.assertNotIn(rule, self.hits(f"{group} 7"))
        self.assertIn("symplectic-two", self.hits("PSp 8 2"))
        self.assertNotIn("symplectic-two", self.hits("PSp 8 4"))

    def test_invalid(self):
        for s in [
            "PSL 1 7",
            "PSL 2 12",
            "Sz 2^8",
            "2F4 2",
            "Ree 8",
            "PSp 5 7",
            "Omega 6 11",
            "POmega- 7 2",
            "SL 2 3^0",
            "PSU 3 4^2",
            "Sz 2",
            "PSL 2 1",
            "PSL",
            "M23 2",
        ]:
            with self.subTest(s=s), self.assertRaises(ValueError):
                self.db.parse(s)
        with self.assertRaises(ValueError):
            self.db.simple(10**9 + 1)

    def test_cli(self):
        def cli(*args):
            return json.loads(subprocess.check_output([ROOT / "atlas", *args, "--json"]))

        self.assertEqual(cli("status", "SL", "2", "13")["status"], "reported")
        self.assertEqual(cli("reductions", "SL", "2", "17")["center_order"], 2)
        self.assertIn("mathieu", cli("references", "M23"))
        self.assertIn("u389-lean", cli("references", "PSU", "3", "9"))
        self.assertIn("level157-lean", cli("references", "PSL", "3", "8"))
        self.assertEqual(cli("unresolved", "--simple", "--max-order", "100000000"), [])
        self.assertEqual(len(cli("unresolved", "--simple")), 3)
        self.assertEqual(len(cli("unresolved", "--simple", "--include-reports")), 11)
        self.assertEqual(
            [r["group"] for r in cli("unresolved")],
            ["SL 2 25", "SL 2 27", "SL 2 29", "SL 2 31", "PSL 3 11", "PSU 3 13", "PSL 4 4"],
        )
        self.assertEqual(cli("unresolved", "--max-order", "10000"), [])
        watch = cli("unresolved", "--max-order", "10000", "--include-reports")
        self.assertEqual([r["group"] for r in watch], ["SL 2 17"])
        self.assertIn("sl17-lean", cli("references", "SL", "2", "17"))

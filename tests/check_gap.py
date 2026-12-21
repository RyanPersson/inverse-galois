"""Optional independent checks with GAP. Run with python3 -m tests.check_gap."""

import os
import subprocess

from atlaslib.catalog import Atlas
from atlaslib.verify import require, verify


def gap_name(g):
    parts = g.split()
    if len(parts) == 1:
        return {"Tits": "2F4(2)'"}.get(g, g)
    if parts[0] == "A":
        return "".join(parts)
    if len(parts) == 2:
        return f"{parts[0]}({parts[1]})"
    k, d, q = parts
    if k in ("POmega+", "POmega-"):
        return f"O{d}{k[-1]}({q})"
    return {"PSL": "L", "PSU": "U", "PSp": "S"}[k] + f"{d}({q})"


def main():
    db = Atlas()
    verify(db)
    coeff = db.data["m23"]["coefficients"]
    # The only input interpolated into GAP is a list of checked integers.
    require(all(type(x) is int for x in coeff), "expected integer coefficients")
    program = (
        f"coeff:={coeff[::-1]};;\n"
        + r"""
LoadPackage("ctbllib");;
for g in SimpleGroupsIterator(1,10^9) do
  Print("group ",IsomorphismTypeInfoFiniteSimpleGroup(g).shortname," ",Size(g),"\n");
od;
for name in ["M11","M12","M22","M23","M24","J1","J2","J3","J4","HS","McL","He",
             "Ru","Suz","ON","Co1","Co2","Co3","Fi22","Fi23","Fi24'","HN","Ly","Th","B","M"] do
  Print("sporadic ",name," ",Size(CharacterTable(name)),"\n");
od;
for q in [2,3,4,5,7,8,9,11] do
  for pair in [["SL", SL(2,q)], ["PSL", PSL(2,q)]] do
    if IdGroupsAvailable(Size(pair[2])) then
      id := IdGroup(pair[2]);;
      Print("small ", pair[1]," ",q," ",id[1]," ",id[2],"\n");
    fi;
  od;
od;
poly := UnivariatePolynomial(Rationals,coeff);;
disc := Discriminant(poly);;
if disc>0 and RootInt(disc)^2=disc then Print("square\n"); fi;
types := Set(List(ConjugacyClasses(MathieuGroup(23)),
    c-> SortedList(CycleLengths(Representative(c),[1..23]))));;
for p in [5,7,11,29,37,41,59,83] do
  f := UnivariatePolynomial(GF(p),coeff*One(GF(p)));;
  degrees := SortedList(List(Factors(f),Degree));;
  if Degree(Gcd(Derivative(f),f))=0 and degrees in types then
    Print("type ",p," ",JoinStringsWithSeparator(List(degrees,String),","),"\n");
  fi;
od;
QUIT;
"""
    )
    proc = subprocess.run(
        [os.getenv("GAP", "gap"), "-q", "-r", "-T", "-b"],
        input=program,
        text=True,
        capture_output=True,
        check=True,
        timeout=180,
    )
    require("Error," not in proc.stdout + proc.stderr, proc.stderr + proc.stdout[-300:])
    lines = proc.stdout.splitlines()
    found, orders, small, cycles = [], {}, {}, {}
    for line in lines:
        if line.startswith("group "):
            _, name, size = line.split()
            found.append((name, int(size)))
        elif line.startswith("sporadic "):
            _, name, size = line.split()
            orders[name] = int(size)
        elif line.startswith("small "):
            _, k, q, n, i = line.split()
            small[f"{k} 2 {q}"] = [int(n), int(i)]
        elif line.startswith("type "):
            _, p, factors = line.split()
            cycles[int(p)] = factors
    expected = db.simple()
    require(len(found) == len(expected), "simple-group count mismatch")
    for group in expected:
        candidates = [
            (gap_name(s), group["size"])
            for s in [group["group"], *group["aliases"]]
            if not s.startswith(("2.A ", "SL ", "Omega "))
        ]
        g = next((pair for pair in candidates if pair in found), None)
        require(g is not None, f"missing {candidates}")
        found.remove(g)
    require(orders == db.sporadic, "sporadic order mismatch")
    require(small == db.snapshot["smallgroups"], "SmallGroups ID mismatch")
    require(
        "square" in lines and len(cycles) == 8 and cycles.get(29) == "23",
        "M23 polynomial check failed",
    )
    print(
        f"GAP agrees on all {len(expected)} names and orders, 26 sporadic orders and 15 SmallGroups IDs."
    )
    print("M23 example has square discriminant and compatible factor degrees", cycles)
    print("These checks alone do not identify its Galois group.")


if __name__ == "__main__":
    main()

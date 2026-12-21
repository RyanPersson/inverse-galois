"""Run the exact GP checks and optionally compute the trace in the TruthMines tower."""

import argparse
import json
import os
import subprocess
from hashlib import sha256
from pathlib import Path

CHECK = Path(__file__).with_suffix(".gp")
PASS = "PASS: SL2(17) arithmetic checks"
# The parser below is for the integer tables at TruthMines 93b584268c56 only.
DIGESTS = {
    "BasePolyF18": "ee226a15da779c9d965d50aa5ec997a311ec530105de6d84525bd033d0d588ba",
    "Ok18Ring": "075f621d1f6d5a770d34a174ba18a3c06dce6464d9284f8881ed53f9c4b3c04e",
    "Tower4896": "e901b71ee664ebc7c4439c901867052a7c865e9a701fc38662db724f685e2c02",
}


def run_gp(script=CHECK, marker=PASS):
    proc = subprocess.run(
        [os.environ.get("GP", "gp"), "-q", "-f", "-s", "256M", str(script)],
        check=False,
        capture_output=True,
        text=True,
    )
    # GP can report a parse error while exiting successfully.
    if proc.returncode or proc.stderr or not proc.stdout.rstrip().endswith(marker):
        raise ValueError(proc.stdout + proc.stderr)
    return proc.stdout


def source(root, name):
    raw = (root / "TruthMines" / "InverseGaloisOverQ" / (name + ".lean")).read_bytes()
    if sha256(raw).hexdigest() != DIGESTS[name]:
        raise ValueError(f"Expected {name}.lean at the pinned TruthMines revision")
    return raw.decode()


def literal(text, name):
    # These particular Lean literals are integers or lists in JSON syntax.
    body = text.split("def " + name + " :", 1)[1].split(":=", 1)[1]
    return json.loads(body.split("\n\n", 1)[0].strip())


def power_traces(coeffs):
    """Traces of 1, a, ..., a^(n-1) by Newton identities, with coeffs low to high."""
    n = len(coeffs) - 1
    if n < 1 or coeffs[-1] != 1:
        raise ValueError("Expected a monic polynomial of positive degree")
    traces = [n]
    for k in range(1, n):
        s = k * coeffs[n - k] + sum(coeffs[n - j] * traces[k - j] for j in range(1, k))
        traces.append(-s)
    return traces


def tower_trace(root):
    f = literal(source(root, "BasePolyF18"), "f18IntTail") + [1]
    gp_f = CHECK.read_text().split("return(Polrev(", 1)[1].split("));", 1)[0]
    if len(f) != 19 or json.loads(gp_f) != f:
        raise ValueError("The GP and Lean polynomials differ")
    traces = power_traces(f)
    ring = source(root, "Ok18Ring")
    d = literal(ring, "dZk18")
    basis = []
    for i in range(18):
        row = literal(ring, f"pZkRow{i}")
        if len(row) > 18:
            raise ValueError("Unexpected power of the stem generator")
        tr, rem = divmod(sum(c * traces[j] for j, c in enumerate(row)), d)
        if rem:
            raise ValueError("Nonintegral trace")
        basis.append(tr)
    # For deg h = 8 monic, the relative trace of A(beta)/h'(beta)
    # is the coefficient of X^7 in A. See docs/sl2-17.md.
    numerator = literal(source(root, "Tower4896"), "aGamOk18")
    if len(numerator) != 8:
        raise ValueError("Expected a degree-seven numerator")
    trace = sum(c * t for c, t in zip(numerator[7], basis, strict=True))
    if trace <= 0:
        raise ValueError("The positive trace test failed")
    return trace


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--truth-mines", type=Path, help="path to the pinned TruthMines checkout")
    args = parser.parse_args()
    print(run_gp(), end="")
    if args.truth_mines:
        print("Tr(E144/ℚ)(γ) =", tower_trace(args.truth_mines))

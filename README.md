# Inverse Galois Atlas

Which finite groups occur as Galois groups of finite extensions of **ℚ**? This repository tracks theorems, explicit examples and recent claims. It lets you check which results apply to a particular group and follow each match back to the literature.

**[Read the survey](STATUS.md)** · [Explore offline](dashboard/index.html) · [Lean proofs](docs/lean.md) · [Bibliography](data/references.json) · [Research priorities](ROADMAP.md)

## Where things stand on 20 December 2026

| Question | Answer |
| --- | --- |
| Every finite group? | Still open. [Finite solvable groups, symmetric groups and alternating groups](STATUS.md#the-general-problem) are known. Realizing the simple factors does not settle arbitrary extensions. |
| Every PSL₂ over a prime field? | **Yes.** [Zywina](https://arxiv.org/abs/1303.3646) handles every prime ≥ 5. The smaller cases are solvable. |
| Every PSL₂ over an extension field? | No general solution found. [Explicit ranges and density theorems](STATUS.md#psl2-over-finite-fields) cover many cases. In characteristic two, [Wiese](https://math.uni.lu/~wiese/thesis/Thesis.pdf#page=85) covers every degree through 77. |
| Do PSL₂(17) and PSL₂(23) lift? | **Yes, for specific fields.** At [17](docs/sl2-17.md) a degree-18 polynomial passes the local lifting tests, and a separate Lean proof constructs the entire field. At [23](docs/lean-review.md#the-lift-at-23) an external Lean proof starts with a degree-24 polynomial. Both groups admit totally real SL₂ realizations. |
| All 26 sporadic groups? | The [M₂₃ preprint](https://arxiv.org/abs/2608.08538v2) reports the last case, including a regular realization. |
| All small nonabelian simple groups? | Of **161** isomorphism classes of order ≤ 100 million, **154** have established references and **7** rely on [recent reports](STATUS.md#seven-updates-to-the-small-simple-group-list). |
| What remains? | [Groups of Lie type](STATUS.md#other-groups-of-lie-type) with specific field sizes and ranks, and [extension problems](STATUS.md#lifting-from-psl2-to-sl2) even for known quotients. The least unresolved group is unknown to this project. |

The labels refer to the literature. **No match** means that no rule here answers the question. A blank cell is an invitation to look for a source.

The [external Lean review](docs/lean-review.md) records what we rebuilt and which proofs we inspected at source. For the seven recent cases, it separates two explicit splitting-field proofs from partial results for three more groups.

## Look up a group

Clone the repository and open [dashboard/index.html](dashboard/index.html) in a browser. It works offline with JavaScript enabled. GitHub shows the HTML source, so open the local file to use the controls. Select a field, switch between PSL₂ and SL₂, or inspect the historical list, families and timeline.

For a lookup, the command line needs only Python 3.10 or newer.

```sh
./atlas status PSL 2 49
./atlas status SL 2 '2^9'
./atlas reductions SL 2 17
./atlas status SL 2 23
./atlas references PSU 3 4
./atlas family PSL --dimension 2
./atlas coverage Suzuki
./atlas references M23
./atlas simple --max-order 100000000
./atlas unresolved --simple --include-reports
./atlas unresolved --max-order 10000 --json
```

For example, the first query finds an established ordinary realization over ℚ and a more recent claim of regularity over ℚ(t). The third lists the two approaches to SL₂(17) alongside its central quotient. Append `--json` to any lookup to see the conditions, sources and route of each match.

The `simple` command enumerates nonabelian simple groups up to the audited bound. By default `unresolved` filters a short [watch list](data/snapshot.json). With `--simple` it searches the bounded simple list instead. Add `--include-reports` to retain cases resting only on recent claims.

## Check the work

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements-dev.txt
./atlas verify
python -m unittest discover -v
./atlas dashboard --check
```

Run `./atlas dashboard` after editing the source data or template. With GAP, CTblLib and SmallGrp available, `python -m tests.check_gap` independently checks group names, orders, selected SmallGroups IDs and arithmetic for the M₂₃ example.

With PARI/GP installed, `python -m tests.check_sl17` checks the degree-18 example, the two triple-sum factors and ramification at ten primes. [Reproduction instructions](docs/sl2-17.md#reproduction) include a check of the signature of the explicit tower.

The Lean package is independent of the Python tools. It proves foundational reductions, [the finite abelian case](GaloisAtlas/Abelian.lean) and [a totally real twist for SL₂](GaloisAtlas/RealTwist.lean) using Lean and Mathlib v4.36.0. See the [build and proof guide](docs/lean.md) for exact statements, external projects and verification limits.

To add a result, follow the [data and contribution guide](CONTRIBUTING.md). Research on [tensor invariants](docs/tensors.md) is exploratory and contributes no status rules.

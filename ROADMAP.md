# Research priorities

[Remaining groups](REMAINING.md) · [Current survey](STATUS.md) · [Data conventions](CONTRIBUTING.md) · [Proof boundary](docs/lean.md)

## 1. Audit the seven reports

- [ ] Track revisions, corrections and publication status of the [seven recent cases](STATUS.md#seven-updates-to-the-small-simple-group-list). Preserve a link to the exact version checked. Revisit the claims together when they share a mathematical dependency.
- [ ] Start with M₂₃. Reproduce the authors' full splitting-field group certification or give another certificate. The existing modular tests only check necessary conditions.
- [ ] Rebuild the [two degree-65 specialization proofs](docs/lean-review.md#two-degree-65-polynomials) from their inputs. Check the remaining steps to regularity, including the cubic base change for Sz(8).
- [ ] For PSL₃(8), PSU₃(8), PSU₃(9) and Sz(32), record separately the Hecke computations, attachment theorem, field of definition and proof of the exact image. Check which inputs the proposed PSL₃(128) extension reuses.

## 2. Determine more exact parameters

- [x] Extend the [simple group list](REMAINING.md#the-bounded-list) to order one billion and check the [level-83 calculation for PSL₂(729)](docs/hecke.md#level-83).
- [ ] Independently review the level-83 argument. Check binary degrees beyond 77 against additional tables.
- [ ] Verify the [level-88 global inputs](docs/hecke.md#level-88) for PSL₃(11) and PSU₃(13). Search for PSL₄(4) under the names SL₄(4) and PΩ₆⁺(4).
- [ ] Resolve the change of variables in Nesterov's Theorem 1 before encoding its general conditions. Test low dimensions and both linear and unitary cases against worked examples.
- [ ] Cover more of the classical rigidity literature. For E₆, ²E₆, E₇, ³D₄ and the Ree families, first identify which results give the simple group over ℚ. Record an auxiliary base field or an unspecified image as such.
- [ ] Keep regular, ordinary, totally real and ramification-constrained statements independently queryable, even if several apply to the same group.

## 3. Investigate small nonsimple groups

- [x] Check [SL₂(17)](docs/sl2-17.md). The direct construction and a second argument using a degree-18 projective field both give a proper realization.
- [ ] Investigate [SL₂(25) and SL₂(29)](REMAINING.md#beyond-simple-groups). Extend the [local calculation at 17](docs/sl2-17.md#local-calculations) to other projective fields. Record the actions of inertia and Frobenius separately, especially at involutions.
- [ ] Begin at the [documented all-groups bound](STATUS.md#how-small-could-a-gap-be). Enumerate all nonsolvable isomorphism classes over an explicitly delimited range where group libraries provide complete coverage. Publish which orders were enumerated and which were skipped.
- [ ] Record quotient maps, split extensions with nilpotent kernel, direct-product hypotheses and sources for residual candidates. A claim of a least unresolved group must account for every smaller order and the limits of the literature search.

## 4. Extend the checked mathematics

- [x] Rebuild and audit [FelixDou's solvable proof](docs/lean-review.md#solvable-groups-and-extensions) and [the SL₂(23) lift](docs/lean-review.md#the-lift-at-23) on their original toolchains.
- [x] Prove [properness for perfect central extensions](GaloisAtlas/Embedding.lean) and [total reality by twisting](GaloisAtlas/RealTwist.lean).
- [ ] Build and audit Timeroot's separate Shafarevich proof. The [first review](docs/lean-review.md#regular-realizations) built the regular families and selected ordinary results.
- [ ] Formalize further reductions for proper lifts and disjoint realizations. Identify the precise specialization theorem needed to obtain ordinary realizations from regular covers.
- [ ] Develop independently checkable certificates for explicit polynomials. Keep external computation separate from what Lean has reconstructed.
- [ ] Investigate [fixed-point counts and multiplication tensors](docs/tensors.md) separately from the theorem catalogue.

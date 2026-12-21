# External Lean review

**19 December 2026** · [Atlas library](lean.md) · [Survey](../STATUS.md) · [Evidence labels](../CONTRIBUTING.md#evidence)

**Correction, 20 December 2026.** The original review missed the [TruthMines proof of SL₂(17)](sl2-17.md) submitted on 17 December. The addendum covers this realization, the totally real twist and a second argument using the lifting strategy at 23.

On 19 December we rebuilt a proof of **SL₂(23) over ℚ**. Among the [seven recent simple-group reports](../STATUS.md#seven-updates-to-the-small-simple-group-list), two have complete Lean statements for specific splitting fields and three have formalized steps. We found no complete Lean realization for M₂₃ or Sz(32) in the projects checked.

We checked the default branches of the three previously cited projects. All three still pointed to the same revisions. We expanded the review to individual group repositories, proof collections and a versioned research archive. This is a snapshot of public work we could locate. Absence from the table cannot establish that a case is open.

| Question | What we checked | Scope |
| --- | --- | --- |
| [SL₂(23)](#the-lift-at-23) | Built the solution, audited the axioms and replayed 36 modules | Ordinary over ℚ. The projective witness is totally real. |
| [Sz(8) and PSU₃(4)](#two-degree-65-polynomials) | Inspected statements, inputs and upstream audit records | Specific degree-65 polynomials over ℚ. Regular covers need separate proofs. |
| [PSL₃(8)](#level-157) | Replayed 64 modules and audited 486 theorems | Image calculation at one level assuming a representation with the required properties. |
| [PSU₃(8) and PSU₃(9)](#unitary-descent) | Built the library and inspected seven axiom reports | Hecke symmetry, finite calculations and descent. The Galois attachment and full image remain external. |
| [Solvable groups and extensions](#solvable-groups-and-extensions) | Replayed all 12 project modules and audited 165 declarations | Shafarevich over ℚ, specialization and lifting theorems. The general reduction retains two premises. |
| [Regular realizations](#regular-realizations) | Built five targets and inspected 14 axiom reports | Symmetric, alternating and several solvable families. Additional rigidity examples were read at source. |
| [Other projects](#other-projects) | Built selected variants and inspected related libraries | Cyclic, abelian and symmetric proofs, specialization tools and obstructions. |

“Standard axioms” here means a subset of `propext`, `Classical.choice` and `Quot.sound`. A kernel replay checks the compiled declarations of the named modules. We used dependency caches, including Mathlib and Tau Ceti. We did not independently replay every dependency or run a formal comparison of the different projects' definitions. The [audit files](../audits) run in the **external** checkouts and add no dependencies to the atlas.

## The lift at 23

[The README lists ten open targets](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/README.md#L10). The proofs in this revision close them. [Solution.lean](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/Solution.lean#L22) proves `Sl2F23Galois.sl2_f23_isRealizable` without hypotheses. Import `Solution` alone. The challenge file contains an admitted theorem with the same name.

1. The [degree-24 polynomial](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/Targets.lean#L46-L85) has totally real splitting field with group PSL₂(23), of order 6,072.
2. The [assembly](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/Targets.lean#L162) handles the real place and every odd prime, singling out 7, 13, 23, 47, 61 and 113. [The reduction](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/Sl2F23Galois/EmbeddingReduction.lean) uses reciprocity at 2 and kills the global obstruction. Perfectness makes the lift surjective.
3. [Our check](../audits/SL23.lean) unpacks the witness, derives finite dimensionality from finiteness of the full automorphism group and reverses the isomorphism. This gives the atlas witness for SL₂(23), of order 12,144. The lift theorem gives no signature. A [quadratic twist](../GaloisAtlas/RealTwist.lean) gives existence of a totally real realization. The [calculation at 17](sl2-17.md) requires different local data.

The upstream audit passed for 3,399 library declarations and 15 declarations in `Targets`. The final theorem, the projective statements and the finite-witness restatement use only standard axioms. The following commands reproduce the checks with Lean **4.37.0-rc1**. Set `ATLAS` to the absolute path of this repository and work in the external checkout at `51cbff371d6707f60e2d83f004548547a8bf3616`.

```sh
lake exe cache get
export LAKE_CONFIG="$PWD/scripts/lake-cache.toml"
lake cache get --package TauCeti --service tauceti-trusted --repo TauCetiProject/TauCeti \
  --rev d550c8faf2c31ba057803c8f6ea9b6864684faa4 --mappings-only
lake build Sl2F23Galois Solution
lake env lean scripts/Audit.lean
lake env lean "$ATLAS/audits/SL23.lean"
lake env leanchecker -v Sl2F23Galois Targets Solution
```

## Two degree-65 polynomials

Both repositories pin **4.34.0-rc2**. We inspected the endpoints and upstream outputs without running these two large builds. Both identify groups by isomorphism. Matching orders alone would be insufficient.

- **Sz(8)**. Biallas's [`gal_specialization_equiv_suzuki`](https://github.com/sebastianbiallas/sz8-over-q/blob/1fec485dad123e41af9f5260de2270e452a2ba28/lean/Sz8/Galois/SuzukiGalois.lean#L21) identifies the splitting-field group with a matrix Suzuki group over 𝔽₈ of order 29,120. The input is `t = −7/5`, equivalently `s = 0`. [Appendix A uses a different field at `s = 1`](https://github.com/sebastianbiallas/sz8-over-q/blob/1fec485dad123e41af9f5260de2270e452a2ba28/README.md#L73-L74). The [generic group before base change](https://github.com/sebastianbiallas/sz8-over-q/blob/1fec485dad123e41af9f5260de2270e452a2ba28/lean/README.md#L21-L28) has order 87,360. The regular Sz(8) result after cubic base change lies outside that proof. The [upstream report](https://github.com/sebastianbiallas/sz8-over-q/blob/1fec485dad123e41af9f5260de2270e452a2ba28/lean/reproducibility.json) lists 235 declarations. We matched both polynomial and monodromy data hashes and 154 of 157 source hashes. The differences were `README.md`, `tools/build_batches.py` and `tools/full_build.sh`.
- **PSU₃(4)**. Shaska's [`paper_gal_iso`](https://github.com/sha-aims/u34-over-q/blob/58bf4801753688e6e29da093b4013113d2254469/lean/U34/Galois/MainTheorem.lean#L241-L258) gives SU₃(4) for Corollary 5.2, and `card_paper_gal` gives 62,400. The center has order gcd(3, 4 + 1) = 1, so SU₃(4) equals its projective quotient. We compared all 66 integers in [`PaperPoly.PL`](https://github.com/sha-aims/u34-over-q/blob/58bf4801753688e6e29da093b4013113d2254469/lean/U34/Galois/PaperPoly.lean) to [the published polynomial file](https://github.com/sha-aims/u34-over-q/blob/58bf4801753688e6e29da093b4013113d2254469/data/u34-poly-Q.txt). All matched. The [upstream audit](https://github.com/sha-aims/u34-over-q/blob/58bf4801753688e6e29da093b4013113d2254469/audit.out) reports standard axioms. The regular cover in Theorem 5.1 is a separate claim.

## Level 157

[Codex and Alexander Antonov, version 2](https://isitsolved.com/journal/2612.01513/from-a-generalized-hecke-eigenspace-at-level-157-to-the-full) supply [Finite157v2.zip](https://files.isitsolved.com/files/edff8c325311bc93f92831e6b85a876894ff8c914bb8020812d0c0120076bc04/Finite157v2.zip) for Lean **4.33.1**. We verified the archive digest `edff8c325311bc93f92831e6b85a876894ff8c914bb8020812d0c0120076bc04` and its internal checksums, then ran `python3 -B replay.py` in a fresh extraction. All 486 named theorems passed the standard-axiom check and all 64 modules replayed.

In `Frobenius157.lean`, `At157.frobenius_image` assumes a representation, representatives covering the image classes, trace conditions and local matches at 3 and 7. It identifies the image after determinant normalization up to conjugation. The determinant-one variant is `At157.unnormalized_image`. The target is an explicit matrix model of SL₃(8), whose center is trivial since gcd(3, 7) = 1. This addresses the image step. Constructing a compatible arithmetic representation and treating levels 223 and 271 in [Shaska's Theorem A](https://arxiv.org/abs/2612.00708v1) remain separate tasks.

## Unitary descent

[Shestakov's manuscript, Theorems 1.1–1.2 and §6](https://doi.org/10.5281/zenodo.24760641) treats PSU₃(8) at level 223, PSU₃(9) at levels 181 and 281, and a threefold product. It explicitly invokes Scholze's torsion-cohomology theorem. This is a separate source from [Shaska's preprint](https://arxiv.org/abs/2612.03027v1).

In [the Lean subproject](https://github.com/mixox1/u3-galois-realizations/tree/18dfab0b7a7f4d60fc5e6d01b15b6e26ee564f0e/lean4) (**4.37.0-rc1**), run `lake build` then `lake env lean "$ATLAS/audits/U3.lean"`. The [seven checks](../audits/U3.lean) separate two kinds of evidence.

- [Hecke intertwining and eigenvalue symmetry](https://github.com/mixox1/u3-galois-realizations/blob/18dfab0b7a7f4d60fc5e6d01b15b6e26ee564f0e/lean4/U3Galois/GlobalHecke.lean#L451), Proposition 4.2 and [unitary descent for q = 8 and 9](https://github.com/mixox1/u3-galois-realizations/blob/18dfab0b7a7f4d60fc5e6d01b15b6e26ee564f0e/lean4/U3Galois/DescentFiniteFields.lean#L241) use only standard axioms.
- `corollary32_level223` and `hecke_at_three` depend on `native_decide`, adding trust in native execution. The [project's scope table](https://github.com/mixox1/u3-galois-realizations/blob/18dfab0b7a7f4d60fc5e6d01b15b6e26ee564f0e/README.md) also distinguishes external matrix reconstruction, attachment, surjectivity and independence. There is no full realization theorem in this Lean build.

## Solvable groups and extensions

In [FelixDou/lean-inverse-galois](https://github.com/FelixDou/lean-inverse-galois/tree/2316b98299e5e17333b01cf709f1e930b4403709) (**4.33.1**), `lake build` and `lake env python3 scripts/verify.py` passed. The [audit](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/scripts/Audit.lean) includes the following results.

| Result | Exact use |
| --- | --- |
| [Shafarevich](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/Shafarevich.lean#L11) | Every finite solvable group occurs over ℚ. The witness includes finite degree and an isomorphism from the group to the full automorphism group. |
| [Specialization](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois.lean#L24-L33) | A finite group realized over ℚ(t) occurs over ℚ. This implication requires no regularity assumption. |
| [Independent nilpotent realizations](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/PrimeLifting.lean#L7478-L7480) | [`independent_nilpotent`](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/PrimeLifting.lean#L7584) produces a map onto the nilpotent group that stays onto upon restriction to the kernel of a given finite quotient map. |
| [Split p-group lift](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/RelativeLifting.lean#L4312) | Given an action of H on a finite p-group P, lift a **specified** continuous epimorphism onto H to one onto P ⋊ H. This requires a split extension. |
| [Alternating kernels](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/ArithmeticGeometry.lean#L9233) | The kernel can be a product of Aₙ with different degrees, each 5 or ≥ 7. A realizable quotient suffices. The theorem gives no prescribed quotient field. The [ordinary Aₙ theorem](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/ArithmeticGeometry.lean#L8342) includes A₆. |
| [Perfect central covers](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/CentralModels.lean#L749) | If M is finite perfect and surjects onto a power of Aₙ (n = 5 or ≥ 7) with central 2-group kernel, M ⋊ H occurs for any action of a realizable finite H. |

The [general reduction](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois.lean#L35-L38) requires both [`SmallerSimpleFamilies`](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/Holomorph.lean#L47) and [`RemainingLayers`](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/CentralModels.lean#L817). The former asks for a rational quotient construction for the remaining nonabelian simple groups, including A₆. The latter covers additional semidirect products involving nontrivial nilpotent kernels. The axiom check verifies this implication. Neither premise is supplied.

## Regular realizations

[Timeroot/InverseGaloisProblem](https://github.com/Timeroot/InverseGaloisProblem/tree/973f72c1900fb72c460833448b472899fa659366) (**4.28.0**) uses [relative algebraic closure of ℚ in the extension](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/Statement.lean#L74-L92) for regularity. We built the five imports in [Timeroot.lean](../audits/Timeroot.lean) and checked the 14 named declarations.

```sh
lake build InverseGalois.Rigidity.RET.RegularSymmetric \
  InverseGalois.Rigidity.RET.RegularAlternating InverseGalois.Rigidity.RET.Wreath.SmallGroups \
  InverseGalois.Groups.SmallGroups InverseGalois.Core.Abelian
lake env lean "$ATLAS/audits/Timeroot.lean"
```

- Both regular and ordinary realizations hold in all degrees for [symmetric](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/RegularSymmetric.lean#L143-L151) and [alternating](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/RegularAlternating.lean#L231-L253) groups. These proofs and the [specialization step](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/Specialization.lean#L1107) use standard axioms.
- Also checked with standard axioms were [semiabelian groups](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/Wreath/Main.lean#L221) and [consequences](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/Wreath/SmallGroups.lean#L164-L249) for finite nilpotent groups of class at most two, solvable groups with abelian Sylow subgroups, solvable groups of cube-free order, groups of square-free order, and groups of order below 48 **excluding orders 24 and 32**. These exclusions concern that particular theorem.
- Two of the 14 checks use extra trust. The individual A₅ and dihedral order-10 proofs use `Lean.ofReduceBool` and `Lean.trustCompiler`. The all-degrees alternating proof already handles A₅ with standard axioms.

### Further Timeroot statements inspected at source

The [rigidity examples](https://github.com/Timeroot/InverseGaloisProblem/tree/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/Examples) include permutation models of PGL₂(p) at p = 7, 11, 13, 17, 19, 29, 31 and 37. For example, [PGL₂(17)](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/Examples/PGL2F17.lean#L205) has a regular conclusion over ℚ. The [PSL₂(17) statement](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/Examples/PSL2F17.lean#L449) quantifies over **some number field**. Neither result gives SL₂(17). Likewise, check the base field of the [Mathieu examples](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Catalogue.lean#L182) and the group [Aut(M₂₂)](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/Examples/MathieuM22.lean#L954).

We read the separate [solvable endpoint](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Solvable/Shafarevich/Theorem.lean#L56) at source. The full solvable build above was FelixDou's. The [kaashmonee tree](https://github.com/kaashmonee/InverseGaloisProblem/tree/93207a68c64cc36ae361f14f295b6d71dbbdd73f) overlaps Timeroot's work.

## Other projects

| Project | Review |
| --- | --- |
| [yooeonwoo](https://github.com/yooeonwoo/inverse-galois-abelian-lean/blob/17bb6ba8af08ccc59ce1d4d0b8fcdd90234fd8ae/InverseGaloisAbelian/Proof.lean#L113) · 4.35.0-rc2 | Built `Solution`, checked cyclic and finite abelian variants with standard axioms and replayed `InverseGaloisAbelian.Proof`. As in the SL₂(23) check, the [witness](https://github.com/yooeonwoo/inverse-galois-abelian-lean/blob/17bb6ba8af08ccc59ce1d4d0b8fcdd90234fd8ae/InverseGaloisAbelian/Defs.lean#L11) omits an explicit finite-dimensionality field. |
| [lean-fc-proofs](https://github.com/anatoliiohorodnyk/lean-fc-proofs/blob/4e37e8779287010f34ffc6c817ea45fc26d8ba0a/Proofs/T_InverseGalois_inverse_galois_problem_variants_symmetric_group.lean#L392) · 4.33.1 | Built the cyclic, abelian and symmetric modules. In separate imports each corresponding `InverseGalois.inverse_galois_problem.variants` theorem uses standard axioms. The general declaration in those files uses `sorryAx`. [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/052e41081fc7cd924311c33dbde51b56b2d6dd40/FormalConjectures/Wikipedia/InverseGalois.lean) provides the challenge statements. |
| Tau Ceti · source review | [Specialization preserving the group](https://github.com/TauCetiProject/TauCeti/blob/0e9d92a3853f25ee45d1b1d8c857c001e078f638/TauCeti/FieldTheory/Hilbertian/FullGroup.lean#L435) assumes a Hilbertian base. For an abelian kernel [vanishing of the obstruction](https://github.com/TauCetiProject/TauCeti/blob/0e9d92a3853f25ee45d1b1d8c857c001e078f638/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Cohomology.lean#L110) gives a [weak lift](https://github.com/TauCetiProject/TauCeti/blob/0e9d92a3853f25ee45d1b1d8c857c001e078f638/TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Basic.lean#L92). Surjectivity takes another argument. This source snapshot is newer than the SL₂(23) dependency. |
| Google DeepMind Formal Papers · source review | Hilbert irreducibility over [ℚ](https://github.com/google-deepmind/formal-papers/blob/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/FieldTheory/Galois/HilbertIrreducibilityRat.lean#L616) and [number fields](https://github.com/google-deepmind/formal-papers/blob/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/FieldTheory/Galois/HilbertNumberField.lean#L894) supplies specialization tools. A particular Galois group still needs identification. |
| Other sources | [Recovery.lean](https://github.com/luiscnoguera/Inverse-Galois-problem/blob/9b6e833fe07ae929929e0aab3f6b652f7f9d97c3/formal/Recovery.lean#L144) proves auxiliary lemmas including an obstruction involving an involution. [`inverse_galois_final`](https://github.com/AEjonanonymous/Orbit-Sum-Origami/blob/df833c3fe4125b3bb73bc9cd25b6fdc8a449c54c/Inverse_Galois_Final.lean#L26) assumes symmetry and irreducibility of a polynomial and concludes existence of such a polynomial. It has no Galois-group conclusion. |

The general problem and uniform coverage of PSL₂(pᶠ) over ℚ remain beyond the checked results here. The [later calculation for PSL₂(729)](hecke.md#level-83) uses PARI/GP and has no Lean proof indexed here. See [the survey](../STATUS.md#psl2-over-finite-fields) for the known ranges in the literature.

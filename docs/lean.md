# What Lean verifies

The [Lake package](../lakefile.toml) uses Lean **v4.36.0** and Mathlib **v4.36.0**, with dependency commits in [lake-manifest.json](../lake-manifest.json). The library namespace is `GaloisAtlas`. The database is an independent literature index. Its entries are never imported as axioms.

## Reproduce the build

With [elan](https://github.com/leanprover/elan) installed, work from the repository root. The first command downloads the Mathlib build cache.

```sh
lake exe cache get
lake build
lake env lean tests/Axioms.lean
```

[The audit](../tests/Axioms.lean) prints the axioms used by nine central declarations. On the pinned versions the output contains only `propext`, `Classical.choice` and `Quot.sound`. None of the proofs uses a project axiom or an admitted step. The audit is separate from the default build.

## Local results

| File | What to look for |
| --- | --- |
| [Basic](../GaloisAtlas/Basic.lean) | `Realizable K G` requires a finite-dimensional Galois extension with automorphism group isomorphic to G. `Realizable.of_extension` accepts a witness in any universe. `realizable_iff_surjection` is the equivalence with a continuous surjection from the absolute Galois group, giving the target the discrete topology. The separable closure works over imperfect fields too. |
| [Basic](../GaloisAtlas/Basic.lean) | `realizable_congr` transports a realization across an isomorphism. `Realizable.map` and `Realizable.quotient` prove closure under surjective homomorphisms and quotients by normal subgroups. |
| [Products](../GaloisAtlas/Products.lean) | `realizable_prod_of_linearDisjoint` uses the compositum of linearly disjoint finite Galois subfields in one ambient field. `Realizable.prod` takes two abstract realizations and the hypothesis `NoCommonQuotient`. Goursat's lemma forces the combined map to be surjective. |
| [Embedding](../GaloisAtlas/Embedding.lean) | `EmbeddingProblem` fixes a finite group epimorphism π and a continuous epimorphism ρ onto its quotient. A weak solution is a continuous lift of ρ. A proper solution is also onto. `EmbeddingProblem.realizable_of_proper` realizes the upper group given such a solution. |
| [Variants](../GaloisAtlas/Variants.lean) | Definitions of regular, totally real and polynomial realizations. `TotallyRealRealizable.realizable` and `Realizes.realizable` give ordinary realizations. `Realizes` assumes separability and identifies the group of the splitting field. |
| [Abelian](../GaloisAtlas/Abelian.lean) | `realizable_units` realizes the units modulo any positive integer over ℚ. `realizable_abelian` proves the ordinary inverse Galois problem over ℚ for **every finite abelian group**. |

The abelian proof decomposes the group into cyclic factors. It chooses distinct primes that are 1 modulo the product of their orders. The unit group at each prime has the desired cyclic quotient. The Chinese remainder theorem combines these quotient maps, and the cyclotomic Galois group supplies their common source.

A minimal use of the library is

```lean
import GaloisAtlas

example (G : Type*) [CommGroup G] [Finite G] : GaloisAtlas.Realizable ℚ G :=
  GaloisAtlas.realizable_abelian G
```

**Boundaries.** This library has no general specialization theorem from regular realizations, no proof of Shafarevich's theorem and no proof for the recent simple-group claims. It proves what a proper solution implies. Existence of that solution for a specific lifting problem still needs arithmetic input. The Python matcher and GAP checks are outside the Lean kernel.

## External formalizations

These links pin the revisions whose statements were inspected. They use other Lean versions and are neither dependencies nor locally rebuilt results. The label `external` in a row points to this reading list.

| Project and toolchain | Relevant declarations and scope |
| --- | --- |
| Timeroot/InverseGaloisProblem · 4.28.0 | [The definition over ℚ](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Core/Basic.lean#L29) has the same witness shape as the local one. See [the solvable theorem](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Solvable/Shafarevich/Theorem.lean#L56), [symmetric groups](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/RegularSymmetric.lean#L150) and [alternating groups](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Rigidity/RET/RegularAlternating.lean#L251). Check the [catalogue](https://github.com/Timeroot/InverseGaloisProblem/blob/973f72c1900fb72c460833448b472899fa659366/InverseGalois/Catalogue.lean#L182) carefully. Selected PSL₂ and Mathieu results over an auxiliary number field do not by themselves prove the corresponding ℚ statements. |
| FelixDou/lean-inverse-galois · 4.33.1 | [`shafarevich_solvable_galois`](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois/Shafarevich.lean#L11) gives a finite Galois witness with the group equivalence oriented from G to the automorphisms. Invert it to compare statements. The [general reduction](https://github.com/FelixDou/lean-inverse-galois/blob/2316b98299e5e17333b01cf709f1e930b4403709/InverseGalois.lean#L35-L40) has unproved premises. |
| yooeonwoo/inverse-galois-abelian-lean · 4.35.0-rc2 | [The abelian proof](https://github.com/yooeonwoo/inverse-galois-abelian-lean/blob/17bb6ba8af08ccc59ce1d4d0b8fcdd90234fd8ae/InverseGaloisAbelian/Proof.lean#L113) also uses cyclotomic fields. Its [witness structure](https://github.com/yooeonwoo/inverse-galois-abelian-lean/blob/17bb6ba8af08ccc59ce1d4d0b8fcdd90234fd8ae/InverseGaloisAbelian/Defs.lean#L11) does not carry an explicit finite-dimensionality field. |

Before relying on an external declaration in a local theorem, reproduce the build at its revision, inspect `#print axioms`, compare the exact base and witness, and check the translation in Lean. A challenge statement or an imported conjecture alone is insufficient.

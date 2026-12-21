# What Lean verifies

The [Lake package](../lakefile.toml) uses Lean **v4.36.0** and Mathlib **v4.36.0**, with dependency commits in [lake-manifest.json](../lake-manifest.json). The library namespace is `GaloisAtlas`. The database is an independent literature index. Its entries are never imported as axioms.

## Reproduce the build

With [elan](https://github.com/leanprover/elan) installed, work from the repository root. The first command downloads the Mathlib build cache.

```sh
lake exe cache get
lake build
lake env lean tests/Axioms.lean
```

[The audit](../tests/Axioms.lean) prints the axioms used by 16 central declarations. On the pinned versions the output contains only `propext`, `Classical.choice` and `Quot.sound`. None of the proofs uses a project axiom or an admitted step. The audit is separate from the default build.

## Local results

| File | What to look for |
| --- | --- |
| [Basic](../GaloisAtlas/Basic.lean) | `Realizable K G` requires a finite-dimensional Galois extension with automorphism group isomorphic to G. `Realizable.of_extension` accepts a witness in any universe. `realizable_iff_surjection` is the equivalence with a continuous surjection from the absolute Galois group, giving the target the discrete topology. The separable closure works over imperfect fields too. |
| [Basic](../GaloisAtlas/Basic.lean) | `realizable_congr` transports a realization across an isomorphism. `Realizable.map` and `Realizable.quotient` prove closure under surjective homomorphisms and quotients by normal subgroups. |
| [Products](../GaloisAtlas/Products.lean) | `realizable_prod_of_linearDisjoint` uses the compositum of linearly disjoint finite Galois subfields in one ambient field. `Realizable.prod` takes two abstract realizations and the hypothesis `NoCommonQuotient`. Goursat's lemma forces the combined map to be surjective. |
| [Embedding](../GaloisAtlas/Embedding.lean) | `EmbeddingProblem` fixes a finite group epimorphism π and a continuous epimorphism ρ onto its quotient. A weak solution is a continuous lift of ρ. A proper solution is also onto. `proper_of_weak_of_central` proves this automatically for a central kernel and perfect upper group. `realizable_of_proper` then realizes that group. |
| [RealTwist](../GaloisAtlas/RealTwist.lean) | `Realizable.totallyReal_of_central_involutions` turns an ordinary realization over ℚ into a totally real one if the group is perfect with central involutions. `Realizable.totallyReal_sl2_prime` specializes this to SL₂(𝔽ₚ) for all primes p ≥ 5. The subfield lemma also proves total reality for every subfield of even relative index in an SL₂ extension in odd characteristic. |
| [Projective](../GaloisAtlas/Projective.lean) | `psl2_quotient_of_central_fixed_root` identifies the totally real splitting field of an irreducible monic polynomial of degree > 1 when a root in an SL₂ extension is fixed by the center. The coefficient field for SL₂ must have odd characteristic and at least four elements. The isomorphism to PSL₂ commutes with restriction. |
| [Tame](../GaloisAtlas/Tame.lean) | `tame_relation_split_four` proves the matrix criterion for a tame inertia lift with eigenvalues r and −r, where r² = −1. The arithmetic identification of the inertia group is a separate input. |
| [Variants](../GaloisAtlas/Variants.lean) | Definitions of regular, totally real and polynomial realizations. `TotallyRealRealizable.realizable` and `Realizes.realizable` give ordinary realizations. `Realizes` assumes separability and identifies the group of the splitting field. |
| [Abelian](../GaloisAtlas/Abelian.lean) | `realizable_units` realizes the units modulo any positive integer over ℚ. `realizable_abelian` proves the ordinary inverse Galois problem over ℚ for **every finite abelian group**. |

The abelian proof decomposes the group into cyclic factors. It chooses distinct primes that are 1 modulo the product of their orders. The unit group at each prime has the desired cyclic quotient. The Chinese remainder theorem combines these quotient maps, and the cyclotomic Galois group supplies their common source.

A minimal use of the library is

```lean
import GaloisAtlas

example (G : Type*) [CommGroup G] [Finite G] : GaloisAtlas.Realizable ℚ G :=
  GaloisAtlas.realizable_abelian G
```

**Boundaries.** This library has no general specialization theorem from regular realizations, no proof of Shafarevich's theorem and no proof for the recent simple-group claims. Existence of a weak solution for a specific lifting problem still needs arithmetic input. The Python matcher, GAP and PARI/GP checks are outside the Lean kernel.

## External formalizations

The [19 December review](lean-review.md) and [20 December addendum](sl2-17.md) record pinned revisions, theorem statements, builds and trust assumptions. Use the specified toolchain for each checkout.

| Where to start | What to check |
| --- | --- |
| [SL₂(17)](sl2-17.md#reproduction) | The direct degree-4896 tower and [our application of the twist theorem](../audits/SL17.lean) under Lean 4.35.0. The alternative local argument and the signature of the original witness have separate checks. |
| [SL₂(23)](lean-review.md#the-lift-at-23) | The lift and its finite Galois witness. The [Lean check](../audits/SL23.lean) runs in the external project. |
| [Simple groups](lean-review.md#two-degree-65-polynomials) | Specific polynomials for Sz(8) and PSU₃(4), a [level-157 image proof](lean-review.md#level-157) and [unitary descent](lean-review.md#unitary-descent). |
| [Solvable groups and extensions](lean-review.md#solvable-groups-and-extensions) | Shafarevich, specialization, prescribed lifts and alternating kernels. The general inverse Galois reduction has two unproved premises. |
| [Regular realizations](lean-review.md#regular-realizations) | Symmetric, alternating and semiabelian families. Check the exact group and base in individual rigidity examples. |

The external projects are independent of this Lake package. A row's [Lean label](../CONTRIBUTING.md#evidence) describes its own statement. Inspect the premises even when an axiom audit passes.

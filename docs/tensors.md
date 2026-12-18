# Can higher fixed-point counts detect more?

**Exploratory work.** This page contributes no realization claims to the catalogue. There is a useful finite test that already separates two meanings of “more information”.

## From Galois sets to marks

Let Γ be the absolute Galois group of a field K. Finite continuous Γ-sets form a semiring of isomorphism classes under disjoint union and Cartesian product. Under the finite étale correspondence one uses the set of K-embeddings into a separable closure, with disjoint union corresponding to a product of algebras and Cartesian product to a tensor product.

For a closed subgroup H put $m_H(X)=\# X^H$. This is a semiring homomorphism to the natural numbers. In a disjoint union, a point stays in its summand, so fixed points form the disjoint union of the two fixed sets. In a product, a pair is fixed precisely when both coordinates are fixed. The empty set and singleton give 0 and 1. This is a mathematical argument here, outside the Lean library.

Counting points fixed by every member of a tuple gives exactly

$$
m_{g_1,\ldots,g_r}(X)=m_{\overline{\langle g_1,\ldots,g_r\rangle}}(X).
$$

Indeed, each point stabilizer is closed and contains the generated subgroup if it contains the generators. A finite action factors through a finite quotient, so for a fixed action every tuple count already occurs among its ordinary subgroup marks.

## A reproducible example

Let G = GL₃(𝔽₂) act on the seven points and seven lines of the Fano plane. For any one element the fixed counts agree. Fixed points correspond to nonzero vectors fixed by the matrix. Fixed lines are kernels of nonzero fixed covectors. The dimensions agree because a matrix and its transpose have the same rank after subtracting the identity.

Now take the pair sending $(x,y,z)$ to $(x+y,y,z)$ and $(x+z,y,z)$ respectively. The common fixed vectors satisfy $y=z=0$. The only nonzero one is $(1,0,0)$. Each of the three lines containing this point is preserved, and these are all the common fixed lines.

| Test | Points | Lines |
| --- | ---: | ---: |
| Identity | 7 | 7 |
| Either indicated generator | 3 | 3 |
| Both simultaneously | 1 | 3 |

Run `python3 -m unittest tests.test_fano -v` to [enumerate all 168 matrices](../tests/test_fano.py) and check the pair. This distinguishes permutation actions with equal characters, the phenomenon behind Gassmann equivalence. The calculation gains information over individual character values. It gains nothing over the full table of marks.

## Which questions are left?

1. For A₅ and GL₃(𝔽₂), compute how short a tuple suffices to distinguish each pair of transitive actions. Compare the answers with subgroup generators and the table of marks.
2. For a finite étale algebra, write its multiplication tensor together with the unit and specify the allowed transformations. Test whether a proposed invariant factors through the underlying finite Galois set or through its character. Distinguish invariants of the extension from invariants of its abstract group.
3. For a central extension SL₂(q) → PSL₂(q) with odd q, compare two projective fields with different lifting behavior. A test using only the abstract quotient and its marks cannot distinguish those fields. Try adding the actual local decomposition and inertia maps. Compare with the obstruction in degree-two cohomology before proposing a new criterion.

The objective is a checkable arithmetic constraint, with examples where the additional input changes what can be concluded. Any candidate implication for global realizability needs a separate proof.

# Which groups remain?

**Ordinary inverse Galois problem over ℚ · 20 December 2026**

**PSL₃(11), PSU₃(13) and PSL₄(4)** are the three nonabelian simple groups of order at most one billion for which this atlas still lacks a realization. Two smaller groups worth investigating are **SL₂(25)** and **SL₂(29)**. They are central extensions, so they fall outside the simple group count.

These are **research leads**. An older theorem, an unpublished construction or a different name for a group could remove a lead. The general problem remains open. There is no claim here that any one of these groups is known to be open, that a counterexample exists or that we know the smallest unsettled group.

[Small simple groups](#the-bounded-list) · [Beyond simple groups](#beyond-simple-groups) · [PSL₂](#psl2-over-extension-fields) · [Lie types](#all-16-lie-types) · [Reproduce the list](#reproduce-the-list)

## The bounded list

A group counts as realized if some finite Galois extension of ℚ has exactly that group. **Established** means the atlas has a reference in the established literature. **Reported** means we have a claimed argument awaiting further review. **Unmatched** means neither was found. Regularity over ℚ(t), restricted ramification, total reality, explicit polynomials and complete Lean proofs are separate questions.

| Nonabelian simple groups, by order | Established | Reported only | Unmatched | Classes |
| --- | ---: | ---: | ---: | ---: |
| Up to 100,000,000 | 154 | 7 | 0 | 161 |
| Above 100,000,000 through 1,000,000,000 | 112 | 1 | 3 | 116 |
| **Total** | **266** | **8** | **3** | **277** |

The [GAP check](tests/check_gap.py) compares every name and order against [SimpleGroupsIterator](https://docs.gap-system.org/doc/ref/chap39.html). The enumeration counts isomorphism classes. For example A₈ and PSL₃(4) both have order 20,160 and count separately. GAP checks the population. The [theorem records](data/results.json) supply its labels.

### Three groups to investigate

| Group | Order | Why it is still on the list | What to check next |
| --- | ---: | --- | --- |
| PSL₃(11) | 212,427,600 | The prime is 3 mod 4 and −1 mod 12. It misses both the indexed linear congruences. | At level 88 the predicted determinant-one Frobenius orders are 120 and 133. Check that the system gives a representation over 𝔽₁₁. |
| PSU₃(13) | 811,273,008 | The prime is 1 mod 4 and 1 mod 12. It misses the corresponding unitary congruences. | The same table predicts orders 157 and 56. Check attachment and preservation of a Hermitian form over 𝔽₁₆₉. |
| PSL₄(4) | 987,033,600 | The field has four elements. The indexed prime-field theorem in dimension six does not apply. | Search also under SL₄(4) and PΩ₆⁺(4). The center has order gcd(4, 3) = 1. The familiar S₄(4) in the Lie-type tables denotes a symplectic group. |

For the congruences see [Dieulefait and Vila, §7](https://doi.org/10.1353/ajm.2004.0009) and [Malle and Matzat, II, Theorem 6.8](https://link.springer.com/book/10.1007/978-3-662-55420-3). The dimension-six relation appears in [Zywina, §1](https://arxiv.org/abs/1409.1151). The [level-88 calculations](docs/hecke.md#level-88) explain exactly which steps are still missing. Neither calculation changes the count.

### Eight cases to review

The [2025 inventory](https://davidzywina.github.io/papers/smallGalois.pdf) listed seven missing references up to 100 million. **All seven now have reports.** The eighth entry below comes from extending the bound. It is an argument recorded in this repository.

| Group | Order | Evidence and limits |
| --- | ---: | --- |
| Sz(8) | 29,120 | [Biallas](https://doi.org/10.5281/zenodo.22730384) reports a regular cover. A [Lean project](docs/lean-review.md#two-degree-65-polynomials) treats a specialization. |
| PSU₃(4) | 62,400 | [Shaska](https://arxiv.org/abs/2611.20383v1) reports a regular cover. The [degree-65 example](docs/lean-review.md#two-degree-65-polynomials) has a separate Lean proof. |
| PSU₃(8) | 5,515,776 | [Shaska](https://arxiv.org/abs/2612.03027v1) uses a level-223 system. [Unitary descent](docs/lean-review.md#unitary-descent) is one of the formalized steps. |
| M₂₃ | 10,200,960 | [Huang et al.](https://arxiv.org/abs/2608.08538v2) report a regular realization, completing the sporadic list if confirmed. Our polynomial checks are partial. |
| PSL₃(8) | 16,482,816 | [Shaska](https://arxiv.org/abs/2612.00708v1) reports three realizations. The [level-157 proof](docs/lean-review.md#level-157) checks the image given the input representation. |
| Sz(32) | 32,537,600 | [Jaswal](https://manvirjaswal.github.io/papers/suzuki-galois/jaswal-suzuki-galois.pdf) uses a mod-2 representation. Its automorphic inputs need review. |
| PSU₃(9) | 42,573,600 | [Shaska](https://arxiv.org/abs/2612.03027v1) reports three realizations. The same distinction between attachment and [descent](docs/lean-review.md#unitary-descent) applies. |
| PSL₂(729) | 193,709,880 | [Atlas calculation at level 83](docs/hecke.md#level-83). Two Hecke computations agree. Projective orders 365 and 364 force the full group. Independent review is welcome. |

Four easy-to-miss entries in the larger range already have published results. [Malle and Matzat, II, Theorem 10.3(g,h)](https://link.springer.com/book/10.1007/978-3-662-55420-3) cover PΩ₈⁺(2) and PΩ₈⁻(2). [Shiina, Theorem 0.2](https://www.jstage.jst.go.jp/article/tmj/55/2/55_2_271/_pdf#page=2) covers ³D₄(2) and G₂(4).

## Beyond simple groups

For **arbitrary** finite groups there is no exhaustive list here. The main additional difficulty is constructing a Galois extension with a specified kernel and quotient action. Even a group with just one nonabelian simple factor can require new work.

| Search target | Order | What is known and what is missing |
| --- | ---: | --- |
| SL₂(25) | 15,600 | PSL₂(25) is covered by the [square-field theorem](https://doi.org/10.1006/jsco.1999.0383). Find a projective field that lifts through the central kernel of order two. The coefficient field is 𝔽₂₅, distinct from ℤ/25ℤ. |
| SL₂(27) | 19,656 | [Dieulefait, Florit and Vila, Theorem 5](https://doi.org/10.3390/math10122048) cover PSL₂(27). A proper lift needs a separate argument. |
| SL₂(29) | 24,360 | The first prime after 23. [Zywina](https://arxiv.org/abs/1303.3646) gives the projective group. Look for a totally real projective field and test the finite places. |
| SL₂(31) | 29,760 | Another prime-field lift to check. The point stabilizer in PSL₂(31) has odd order 465, which makes the [local-root argument at 23](docs/sl2-17.md) worth trying. |

For odd $q$, every involution in SL₂($q$) is central. A lift therefore forces complex conjugation to act trivially on the projective field. That necessary condition leaves the finite places to check. The examples at [17](docs/sl2-17.md) and [23](docs/lean-review.md#the-lift-at-23) now have proper lifts. [Karabiyik](https://arxiv.org/abs/2609.03946v1) reports 13 and 19 and treats towers over residue rings.

Beyond these examples, the search includes nonsplit extensions, extensions with nonabelian kernels, and products for which disjoint realizations still need to be supplied. Some broad classes can already be removed.

- **All finite solvable groups** occur by Shafarevich. **All symmetric and alternating groups** occur by Hilbert. See [Jensen, Ledet and Yui, §0.2](https://assets.cambridge.org/97805218/19985/excerpt/9780521819985_excerpt.pdf).
- **Split extensions with nilpotent kernel** work once the quotient is realized, even for a prescribed quotient extension. See [Fehm and Legrand, Theorem 1.2](https://arxiv.org/abs/2011.07536v3). The [Lean review](docs/lean-review.md#solvable-groups-and-extensions) also covers kernels built from alternating groups of degrees 5 or ≥ 7.
- **Direct products** work for linearly disjoint fields. Groups with no common nontrivial quotient satisfy a useful [sufficient criterion](GaloisAtlas/Products.lean).

[Sonn, Theorem 1](https://projecteuclid.org/journals/rocky-mountain-journal-of-mathematics/volume-19/issue-3/Groups-of-small-order-as-Galois-groups-over-Q/10.1216/RMJ-1989-19-3-947.pdf) gives every group of order **strictly below 672**. This bound makes no prediction at 672. The [degree-24 enumeration](STATUS.md#how-small-could-a-gap-be) measures transitive permutation degree. Neither bound can be substituted for the simple-group count.

## PSL2 over extension fields

Write $q=p^f$. **Every prime field is covered.** For a particular extension $\mathbb F_{q^n}$ the exponent to test is $fn$. There is no theorem in the atlas covering all pairs $(p,f)$.

| Slice | Coverage | Examples outside the indexed rules |
| --- | --- | --- |
| $p=2$ | [Wiese](https://math.uni.lu/~wiese/thesis/Thesis.pdf#page=85) covers every exponent through 77. [His table](https://math.uni.lu/~wiese/research/galois/GroupTable.pdf) adds 22, including 79 and 127. | $2^{78}$, $2^{83}$ |
| $f=2$ | [Dieulefait and Vila](https://doi.org/10.1006/jsco.1999.0383) cover all primes below five million and further congruence classes. [Demeio and Gvirtz-Chen](https://arxiv.org/abs/2512.23615v1) report a regular result. | Check larger primes against *all* the criteria before treating them as leads. |
| $f=3,4$ | [Zywina, Theorem 1.6](https://arxiv.org/abs/1508.07916) gives eight classes mod 13 for cubes. [Dieulefait and Vila, Theorem 3.3](https://doi.org/10.1006/jsco.1999.0383) give fourth-power criteria mod 5 and 17. [Individual cases](STATUS.md#psl2-over-finite-fields) extend the lists. | $13^3$, $19^4$ |
| $f\ge5$ | Examples include [3⁵](https://doi.org/10.3390/math10122048) and the [3⁶ calculation](docs/hecke.md#level-83). | $5^5$, $3^7$, $7^8$ |

[Wiese](https://arxiv.org/abs/math/0606732) gives infinitely many degrees for each prime. [Dieulefait and Wiese](https://arxiv.org/abs/0905.1288) give a positive-density set of primes for each degree. Neither quantifier identifies every pair. An unmatched parameter in this table means only that the present rules have no match.

## All 16 Lie types

After accounting for alternating groups and the sporadic reports, the remaining simple-group search is concentrated in Lie type. The [Tits group](https://www.jstage.jst.go.jp/article/tmj/55/2/55_2_271/_pdf#page=2) is already covered. The right column gives **examples to check**, one or more per type. It does not assert that a whole family is open.

| Type | Known foothold over ℚ | Examples to check |
| --- | --- | --- |
| A · PSL | [PSL₂ above](#psl2-over-extension-fields), higher-dimensional [congruence and cover results](STATUS.md#other-groups-of-lie-type) | PSL₃(11), PSL₄(4), PSL₃(16) |
| ²A · PSU | [Prime congruences](https://doi.org/10.1353/ajm.2004.0009), [recent reports at 8 and 9](https://arxiv.org/abs/2612.03027v1) | PSU₃(13), PSU₃(16) |
| B · odd orthogonal | [Zywina](https://arxiv.org/abs/1409.1151) covers all odd dimensions ≥ 5 at primes ≥ 5. [Malle and Matzat, II.7.5](https://link.springer.com/book/10.1007/978-3-662-55420-3) include certain squares. | Ω₇(25) |
| C · symplectic | [PSp₄ at primes ≥ 5](https://arxiv.org/abs/1409.1151) and [symplectic groups over 𝔽₂](https://link.springer.com/book/10.1007/978-3-662-55420-3). Check PSp versus PGSp in larger families. | PSp₆(4) |
| D, ²D · even orthogonal | Both signs over 𝔽₂. [Zywina](https://arxiv.org/abs/1409.1151) gives sign-dependent criteria at odd primes. | PΩ₈⁺(4), PΩ₈⁻(4) |
| G₂ | [Primes ≥ 5](https://arxiv.org/abs/1207.1464), [4](https://www.jstage.jst.go.jp/article/tmj/55/2/55_2_271/_pdf#page=2) and [some extension degrees](https://arxiv.org/abs/0807.0861) | G₂(9) |
| F₄ | [Primes ≥ 5](https://arxiv.org/abs/1511.06871) | F₄(4) |
| E₆, ²E₆ | [Malle and Matzat, II.8.6–7](https://link.springer.com/book/10.1007/978-3-662-55420-3) give prime congruences, including E₆(5) and ²E₆(13). | E₆(7), ²E₆(7) |
| E₇ | [Yun](https://arxiv.org/abs/1112.2434) gives Zariski-dense ℓ-adic images. Identifying the exact finite simple image at a prescribed parameter is a further step. | E₇(2) |
| E₈ | [Primes ≥ 7](https://arxiv.org/abs/1207.1464) | E₈(4) |
| ³D₄ · triality | [Shiina](https://www.jstage.jst.go.jp/article/tmj/55/2/55_2_271/_pdf#page=2) covers ³D₄(2). | ³D₄(3) |
| ²B₂ · Suzuki | [Biallas](https://doi.org/10.5281/zenodo.22730384) and [Jaswal](https://manvirjaswal.github.io/papers/suzuki-galois/jaswal-suzuki-galois.pdf) together report all odd exponents 3 through 21 and selected larger ones. | Sz($2^{23}$) |
| ²G₂, ²F₄ · Ree | Least surveyed here. The small derived group ²F₄(2)′ is a separate case. | ²G₂(27), ²F₄(8) |

For the [2026 cyclic-cover result](STATUS.md#a-2026-result-with-linked-parameters), the field size and dimension depend on the same auxiliary parameters. The atlas does not apply that result to an arbitrary PSL or PSU query.

## Reproduce the list

```sh
./atlas simple
./atlas unresolved --simple
./atlas unresolved --simple --include-reports
./atlas unresolved --simple --max-order 100000000
./atlas unresolved
./atlas status PSL 2 '3^6'
./atlas status SL 2 25
```

The first command lists all 277 classes. The next three return 3, 11 and 0 rows respectively. The fifth searches a [short watch list](data/snapshot.json), returning the four nonsimple examples and the three unmatched simple groups. Append `--json` to export any list. The [check guide](README.md#check-the-work) covers GAP and PARI/GP.

[Full survey](STATUS.md) · [Lean review](docs/lean-review.md) · [Evidence definitions](CONTRIBUTING.md#evidence) · [Research priorities](ROADMAP.md)

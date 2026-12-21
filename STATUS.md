# The inverse Galois problem over ℚ

**Literature survey of 17 December 2026** · [Lean review of 19 December](docs/lean-review.md) · [SL₂(17) update of 20 December](docs/sl2-17.md) · [Remaining groups](REMAINING.md) · [Look up a group](README.md#look-up-a-group) · [Sources](data/references.json) · [Evidence](CONTRIBUTING.md#evidence)

The ordinary question asks, for a finite group $G$, whether there is a finite Galois extension $L/\mathbb Q$ with $\operatorname{Gal}(L/\mathbb Q)\cong G$. The general problem is open. Two advances change the short list considerably. Every prime field already works for PSL₂, and recent manuscripts address all seven entries left unreferenced in a widely used 2025 list of small simple groups.

The remaining work has two distinct parts. **Within the simple groups**, the broad gaps concern groups of Lie type at specified parameters, especially nonprime fields. **Beyond simple groups**, one needs ways to build extensions with the right action, kernel and arithmetic. Knowing all the simple factors would still leave that second problem.

## The general problem

| Scope | What follows over ℚ |
| --- | --- |
| Cyclic, abelian, nilpotent, supersolvable and all finite solvable groups | Shafarevich's theorem gives ordinary realizations. [Jensen, Ledet and Yui, §0.2](https://assets.cambridge.org/97805218/19985/excerpt/9780521819985_excerpt.pdf) discuss the proof history. See also [Fehm and Legrand, Theorem 1.1](https://arxiv.org/abs/2011.07536v3). The atlas has a [Lean proof for abelian groups](docs/lean.md). |
| Symmetric and alternating groups | Hilbert's constructions cover every degree. [Jensen, Ledet and Yui, Theorem 0.2.1](https://assets.cambridge.org/97805218/19985/excerpt/9780521819985_excerpt.pdf). Mestre also realizes the double covers of alternating groups for $n\ge 4$ regularly. [Bayer, §12.0.2](https://abelprize.no/sites/default/files/2021-09/The%20Abel%20Prize%202003-2007%20The%20first%20years%202003_jean_pierre_serre.pdf). |
| Sporadic simple groups | The classical literature covers 25. The 2026 M₂₃ paper reports a regular realization for the last one. See [Malle and Matzat, II §9](https://link.springer.com/book/10.1007/978-3-662-55420-3) and [Huang et al., §1.3 and Corollary 1.5](https://arxiv.org/abs/2608.08538v2). The Tits group is counted separately here. |
| Finite split embedding problems with nilpotent kernel | Proper solutions exist for a prescribed quotient extension, with additional splitting control. This gives many semidirect products. [Fehm and Legrand, Theorem 1.2](https://arxiv.org/abs/2011.07536v3). |
| Local data for solvable groups | [Demeio, Corollary 1.2](https://arxiv.org/abs/2604.18099v2) reports prescribed completions at finitely many places of a number field, excluding finite places dividing the group order and requiring each local Galois group to embed in the target. |

A **regular** realization is a finite Galois extension of ℚ(t) with no new algebraic constants. Hilbert irreducibility gives ordinary realizations by specialization. A **totally real** realization restricts the archimedean behavior. A polynomial is evidence for the group of its **splitting field**. These conditions answer different questions. For example, an irreducible degree-23 polynomial can have splitting field of degree 10,200,960. See [Huang et al., §§1.1–1.2](https://arxiv.org/abs/2608.08538v2).

The [Lean review](docs/lean-review.md#solvable-groups-and-extensions) verifies an external proof of Shafarevich's theorem, specialization from ℚ(t) and a proper lift for a prescribed quotient in the split p-group case. A different theorem gives realizability when the kernel is a product of alternating groups of degrees 5 or ≥ 7 and the quotient is realizable. This theorem allows mixed degrees but leaves the quotient field unspecified. The [regular proofs](docs/lean-review.md#regular-realizations) include all symmetric and alternating groups and several solvable families.

## PSL2 over finite fields

Write $q=p^f$, with $p$ prime and $f\ge 1$. An extension of degree $n$ of $\mathbb F_q$ is $\mathbb F_{p^{fn}}$. A theorem for all primes at $f=1$ therefore does **not** settle the general extension-field question.

| Parameters | Results indexed here |
| --- | --- |
| $f=1$ | **Every prime.** [Zywina, Theorem 1.1](https://arxiv.org/abs/1303.3646) covers $p\ge5$ for the ordinary problem. PSL₂(2) ≅ S₃ and PSL₂(3) ≅ A₄ are solvable. For $p\ge5$ the Shih–Malle criterion gives regularity when at least one of 2, 3, 5, 7 is a nonsquare modulo $p$. See [Demeio and Gvirtz-Chen, p. 1](https://arxiv.org/abs/2512.23615v1). |
| $p=2$ | SL₂ and PSL₂ agree. [Wiese, thesis, Theorem 5.1.1](https://math.uni.lu/~wiese/thesis/Thesis.pdf#page=85) covers **every** $1\le f\le77$. His [companion table, pp. 11–13](https://math.uni.lu/~wiese/research/galois/GroupTable.pdf) lists 22 additional exponents through 127, with gaps. This includes 79 and 127. |
| $f=2$ | [Dieulefait and Vila, Theorems 3.1–3.2](https://doi.org/10.1006/jsco.1999.0383) give ordinary realizations for **all primes below 5,000,000**, and criteria beyond that range. An explicit set has density $1-2^{-10}$, as summarized by [Zywina, §1](https://arxiv.org/abs/1508.07916). |
| $f=2$, regular | [Demeio and Gvirtz-Chen, Theorem 1](https://arxiv.org/abs/2512.23615v1) report a regular realization if the Kronecker symbol $(\ell/p)=-1$ for some prime $\ell\le41$ other than 31. Their bound covers all $p<3{,}267{,}289$. The smaller numerical range comes with a stronger conclusion. |
| $f=3$ | For odd $p$, the classes $\pm2,\pm3,\pm4,\pm6\pmod{13}$ work by [Zywina, Theorem 1.6](https://arxiv.org/abs/1508.07916). Individual results also cover $q=27,125,343$ by [Dieulefait, Florit and Vila, Theorem 5](https://doi.org/10.3390/math10122048). |
| $f=4$ | For $p\ge5$, either $p\equiv2,3\pmod5$ or $p\equiv\pm3,\pm5,\pm6,\pm7\pmod{17}$ suffices by [Dieulefait and Vila, Theorem 3.3](https://doi.org/10.1006/jsco.1999.0383). The case $q=81$ is [Dieulefait, Florit and Vila, Theorem 6](https://doi.org/10.3390/math10122048). |
| $f=5$ and beyond | For example, $q=243$ is covered by [Dieulefait, Florit and Vila, Theorem 5](https://doi.org/10.3390/math10122048). See also the binary table above and the following two infinite-family results. |

### Why infinitely many cases still leave gaps

- Fix **any prime** $p$. Infinitely many $f$ work by [Wiese, Corollary 1.2](https://arxiv.org/abs/math/0606732).
- Fix **any positive degree** $f$. A positive-density set of primes $p$ works by [Dieulefait and Wiese, Theorem 1.1(a)](https://arxiv.org/abs/0905.1288).
- Assuming the stated version of Maeda's conjecture, for every fixed **even** $f\ge2$ a density-one set of primes works with ramification only at $p$ by [Wiese, Theorem 1.1(a)](https://arxiv.org/abs/1210.7157). The odd-degree part there concerns PGL₂.

Neither order of quantifiers identifies every pair $(p,f)$. Even a density-one set can miss particular primes. Try `./atlas status PSL 2 512` and `./atlas status PSL 2 729`. The first uses the explicit binary theorem. For the second, the [level-83 calculation](docs/hecke.md#level-83) gives an ordinary realization of PSL₂(3⁶) awaiting independent review. [Further examples to investigate](REMAINING.md#psl2-over-extension-fields) include PSL₂(3⁷).

## Lifting from PSL2 to SL2

For odd $q$ the extension to solve is

$$
1\longrightarrow C_2\longrightarrow \mathrm{SL}_2(\mathbb F_q)
\longrightarrow \mathrm{PSL}_2(\mathbb F_q)\longrightarrow 1.
$$

A realization of SL₂ gives a projective quotient. In the reverse direction the obstruction depends on the chosen projective field. [Karabiyik, §1.1](https://arxiv.org/abs/2609.03946v1) recalls examples for PSL₂(11) that fail to lift even though other fields yield SL₂(11).

- In even characteristic the center is trivial. In odd characteristic SL₂(3) is solvable, and SL₂(9) is the double cover of A₆. The primes 5, 7 and 11 have earlier regular constructions reviewed in [Karabiyik, §1.1](https://arxiv.org/abs/2609.03946v1).
- For **13 and 19**, [Karabiyik, Theorems 1.1–1.2 and §2.5](https://arxiv.org/abs/2609.03946v1) reports totally real SL₂ extensions. Polynomials of degree 14 and 20 first give projective fields. Böge's local criterion and a twist enter the lifting argument. Corollary 5.1 treats $\mathrm{SL}_2(\mathbb Z/p^m\mathbb Z)$, a different coefficient ring from $\mathbb F_{p^m}$ when $m>1$.
- **SL₂(17)** has order $17(17^2-1)=4{,}896$. [Hexagon 2612.03555v1, Theorem 1.1](https://hexagonmath.org/2612.03555v1), submitted by Toru Tanaka, constructs the full field using a tower of degrees 18, 8, 17 and 2. The [Lean proof](https://github.com/tomato414941/truth-mines/blob/93b584268c568710cf45c22c78812c9a8580bd69/TruthMines/InverseGaloisOverQ.lean#L32) gives an ordinary realization. Our [independent lifting argument](docs/sl2-17.md) starts from Table 1 and checks the projective group and the local conditions at every place. A [separate trace calculation](docs/sl2-17.md#the-signature-of-the-explicit-tower) shows the explicit tower is totally real.
- **SL₂(23)** has order 12,144. [Calegari's example](https://galoisrepresentations.org/2026/09/20/an-even-psl_2f_23-galois-extension/) addresses the projective group. A [separate Lean project](https://github.com/joshuaalsalihi/sl2-f23-galois/blob/51cbff371d6707f60e2d83f004548547a8bf3616/Solution.lean#L22) proves the lift over ℚ. We [rebuilt the proof and checked the finite Galois witness](docs/lean-review.md#the-lift-at-23). Total reality is proved for the PSL₂(23) splitting field. The SL₂(23) theorem gives an ordinary realization.

**Both 17 and 23 admit totally real lifts.** For any prime $p\ge5$, SL₂($p$) is perfect with unique involution $-I$. If complex conjugation maps to $-I$, twisting by the character of ℚ(i) kills it, preserves the projective quotient and retains surjectivity. See the [general Lean theorem](GaloisAtlas/RealTwist.lean). This existence argument alone leaves the signature of any given witness unspecified.

The dependence on the chosen quotient already occurs for cyclic groups. Complex conjugation has order at most two in a $C_4$ extension and therefore maps trivially to its quadratic quotient. So ℚ(i) cannot be that quotient, even though $C_4$ itself occurs over ℚ, for example in ℚ(ζ₅).

## Seven updates to the small simple group list

[Zywina's August 2025 inventory, pp. 1–2](https://davidzywina.github.io/papers/smallGalois.pdf) gives a reproducible baseline. It listed seven cases without a known reference among nonabelian simple groups of order at most $10^8$. **All seven now have reported realizations over ℚ.** These are claims in recent manuscripts. The table summarizes the authors' theorem statements.

| Group | Order | What the 2026 source reports |
| --- | ---: | --- |
| Sz(8) | 29,120 | [Biallas, Theorem 1.1 and Corollary 1.2](https://doi.org/10.5281/zenodo.22730384), September. A cubic change of parameter passes from a cover with group Sz(8) ⋊ C₃ to a regular Sz(8) cover. Appendix A gives a degree-65 specialization. |
| PSU₃(4) | 62,400 | [Shaska, Theorem 5.1](https://arxiv.org/abs/2611.20383v1), November. A regular four-branch-point cover with inertia orders 2, 2, 3, 3. |
| PSU₃(8) | 5,515,776 | [Shaska, Theorem 7.1(i)](https://arxiv.org/abs/2612.03027v1), December. A mod-2 system at level 223, unramified outside 2 and 223. |
| M₂₃ | 10,200,960 | [Huang, Jackson, Lee, Poonen, Pries and Zhang, Theorems 1.1 and 1.3](https://arxiv.org/abs/2608.08538v2), August, revised October. A regular cover and a degree-23 example unramified outside 2, 3 and 23. |
| PSL₃(8) | 16,482,816 | [Shaska, Theorem A](https://arxiv.org/abs/2612.00708v1), December arXiv version. Three linearly disjoint extensions from mod-2 Hecke systems at levels 157, 223 and 271. |
| Sz(32) | 32,537,600 | [Jaswal, Theorem 1.1](https://manvirjaswal.github.io/papers/suzuki-galois/jaswal-suzuki-galois.pdf), 6 December. A mod-2 representation from algebraic modular forms, unramified outside 2 and 7. |
| PSU₃(9) | 42,573,600 | [Shaska, Theorem 7.1(ii)](https://arxiv.org/abs/2612.03027v1), December. Three linearly disjoint extensions from mod-3 classes, two at level 181 and one at 281. |

### How much has been checked?

- **Sz(8) and PSU₃(4)** have [Lean proofs for specific degree-65 polynomials](docs/lean-review.md#two-degree-65-polynomials). We inspected the sources and upstream audits. The regular covers remain separate claims.
- **PSL₃(8), PSU₃(8) and PSU₃(9)** have [formalized steps](docs/lean-review.md#level-157). We replayed the level-157 image calculation and built [Shestakov's unitary descent project](docs/lean-review.md#unitary-descent). The compatible Galois representations still require external input. We found no complete Lean realization of **M₂₃ or Sz(32)** in the projects checked.
- [The GAP test](tests/check_gap.py) compares all **161** names and orders in this range with GAP's simple group iterator, allowing explicit isomorphisms. There are 160 distinct orders. A₈ and PSL₃(4) both have order 20,160 and count separately. The catalogue assigns 154 established entries and 7 reported entries. GAP checks the group list. The realization labels come from the cited literature.
- For [the M₂₃ polynomial](data/m23.json) in Example 1.2, the test verifies a square discriminant and square-free modular factor degrees compatible with M₂₃ at eight primes. It is irreducible modulo 29. These are useful checks of the transcription. A larger group can exhibit the same cycle types. For the identification, see [the paper](https://arxiv.org/abs/2608.08538v2) and [the authors' code](https://github.com/shaowuz/m23isgalois). The atlas has not rerun their Magma certification.
- The recent representation-theoretic arguments need more than a finite Hecke calculation. For example, [Shaska, pp. 2–3](https://arxiv.org/abs/2612.00708v1) discusses attaching a representation to torsion classes and the status of inputs to the trace formula. [Jaswal, §§1 and 5](https://manvirjaswal.github.io/papers/suzuki-galois/jaswal-suzuki-galois.pdf) discusses the automorphic inputs to the Suzuki argument. These dependencies and the full computations have not been independently audited here. The label **reported** leaves that review outstanding. It does not impose a conjectural hypothesis absent from the paper.

## Other groups of Lie type

The [family index](data/families.json) records the 16 Lie types and separates the Tits group. The table below is selective. A family can have infinitely many realizations while leaving many individual ranks and field sizes undecided.

| Family | Representative results and limitations |
| --- | --- |
| A, ²A · linear and unitary | For primes $p\equiv1\pmod4$ one gets PSL₃(p). For $p\equiv3\pmod4$ and $p>3$ one gets SU₃(p), hence PSU₃(p). See the historical remarks after Corollaries 7.3 and 7.5 in [Dieulefait and Vila, pp. 349–351](https://doi.org/10.1353/ajm.2004.0009). Their own representations give ramification control in narrower congruence classes. [Dieulefait, Florit and Vila, Theorems 8–9](https://doi.org/10.3390/math10122048) include PSU₃(5) and PSL₃(7). [Bornstein](https://hexagonmath.org/2612.00948v1) proposes PSL₃(128) from a level-463 system using Shaska's attachment result. See also the cyclic-cover construction below. |
| B, C · odd orthogonal and symplectic | For every prime $p\ge5$, [Zywina, Theorem 1.1 and Corollary 1.3](https://arxiv.org/abs/1409.1151) gives regular realizations of Ω in every odd dimension ≥ 5 and of PSp₄(p). For larger symplectic groups, [Khare, Larsen and Savin, Theorem 1.2](https://arxiv.org/abs/math/0610860) and [Arias-de-Reyna et al., Theorem 1.1](https://arxiv.org/abs/1308.2192) give results with a PSp or PGSp alternative. For odd orthogonal groups see also [Khare, Larsen and Savin II, Theorem 1.2](https://arxiv.org/abs/0807.0861). The exact image and degree matter. |
| D, ²D · even orthogonal | For even dimension $d\ge6$ and prime $p\ge5$, [Zywina, Theorem 1.1](https://arxiv.org/abs/1409.1151) gives the plus sign if $4\mid d$ or $p\equiv1\pmod4$, and minus for $d\equiv2\pmod4$ with $p\equiv3\pmod4$. Both signs work if one of 2, 3, 5, 7 is a nonsquare. Dimension six translates to PSL₄ and PSU₄. [Zenteno, Theorem 1.1](https://arxiv.org/abs/1911.02141) gives infinitely many degrees for odd characteristic in dimensions ≥ 8 with alternatives in both sign and image. |
| G₂, F₄, E₈ | Rigidity gives regular realizations of G₂(p) for $p\ge5$, E₈(p) for $p\ge7$ by [Guralnick and Malle, Theorem 1.3](https://arxiv.org/abs/1207.1464), and F₄(p) for $p\ge5$ by [Guralnick, Lübeck and Yu, Corollary 1.2](https://arxiv.org/abs/1511.06871). [Khare, Larsen and Savin II](https://arxiv.org/abs/0807.0861) also reach G₂ over extensions of some degree divisible by a chosen integer, with an even input required in characteristic three. |
| ²B₂ · Suzuki | [Jaswal, Theorem 1.3 and Table 1](https://manvirjaswal.github.io/papers/suzuki-galois/jaswal-suzuki-galois.pdf) gives 22 further exponents. Together with the two rows above this covers every odd $3\le f\le21$ for Sz(2ᶠ). For every positive odd $t$, Theorem 1.2(b) gives **some** odd multiple $f$ of $t$. It does not promise $f=t$. |
| E₆, ²E₆ | [Malle and Matzat, II, Corollary 8.6 and Theorem 8.7](https://link.springer.com/book/10.1007/978-3-662-55420-3) cover E₆(p) for primes congruent to 2 mod 3 and to 4, 5, 6, 9, 16 or 17 mod 19. For ²E₆(p) the corresponding sufficient conditions are $p>3$, 1 mod 3 and 2, 3, 10, 13, 14 or 15 mod 19. |
| ³D₄ | [Shiina, Theorem 0.2](https://www.jstage.jst.go.jp/article/tmj/55/2/55_2_271/_pdf#page=2) includes a regular realization of ³D₄(2), and also G₂(4). |
| E₇, ²G₂ and ²F₄ | The atlas still needs a systematic survey of exact finite images and base fields. See the [family list](REMAINING.md#all-16-lie-types). The small derived group ²F₄(2)′, called the Tits group, has an older realization cited by [Zywina, p. 2](https://davidzywina.github.io/papers/smallGalois.pdf). |

### A 2026 result with linked parameters

[Nesterov, Theorem 1](https://arxiv.org/abs/2604.27402v1) reports families of PSL and PSU from monodromy of cyclic covers. The dimension and the field degree can grow together. With an auxiliary odd prime $\ell$, put $e=\operatorname{ord}_\ell(p)$ and $d=(\ell-1)n-2$. The linear case has field size $p^e$ when $(\ell-1)/e$ is even. The unitary case uses $p^{e/2}$ when this quotient is odd, with further conditions involving powers of two.

There is a notation issue to resolve before applying this as a general rule. In v1, p. 2 excludes $n\equiv-2\pmod\ell$. The proof on p. 11 starts by excluding $n\equiv-1\pmod\ell$ and reuses $n$ for the dimension. Theorem 4 also specifies an odd prime $p\ne\ell$. The database therefore records the families as context and matches only the explicit example PSL₂(p²) for $p\equiv-1\pmod5$ as reported. The discrepancy is a reason to check the change of variables.

## How small could a gap be?

Three different measurements recur in discussions of the problem.

| Measurement | What the evidence supports |
| --- | --- |
| **Order of an arbitrary finite group** | [Sonn, Theorem 1](https://projecteuclid.org/journals/rocky-mountain-journal-of-mathematics/volume-19/issue-3/Groups-of-small-order-as-Galois-groups-over-Q/10.1216/RMJ-1989-19-3-947.pdf) covers every group of order **strictly below 672**. This is a documented lower bound for a search, with no claim of sharpness or of an open case at 672. |
| **Order of a nonabelian simple group** | The [extended audit](REMAINING.md#the-bounded-list) includes all 277 classes through one billion. Three still need a match. It excludes nonsimple groups, including nontrivial central covers. |
| **Faithful transitive permutation degree** | The M₂₃ paper reports completion through degree 23. [Paderborn's IGP24 report](https://math.uni-paderborn.de/en/news-item/deutsche-mathematiker-setzen-sich-in-internationalem-wettbewerb-gegen-ki-durch-2) reports examples for all 25,000 degree-24 transitive groups up to conjugacy. A prescribed signature is a further question. |

A [2023 MathOverflow discussion](https://mathoverflow.net/questions/443186) is useful for historical leads such as SL₂(13). Its suggestions must be checked against later work. An exhaustive search for a least unresolved case needs a list of **all** candidate isomorphism classes, their quotients and the hypotheses for each proposed lift.

Direct products illustrate the same issue. Two chosen Galois fields give the product if they are linearly disjoint. If the groups have no common nontrivial quotient, this independence follows from Goursat's lemma. Both statements have [local Lean proofs](GaloisAtlas/Products.lean). Two copies of the very same quadratic field instead give a diagonal image. One must check the hypotheses before counting an extension as covered.

[Research priorities](ROADMAP.md) · [Reproducible checks](README.md#check-the-work) · [Source data](data/results.json)

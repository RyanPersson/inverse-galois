# A level-83 calculation and two leads at level 88

[Remaining groups](../REMAINING.md) · [PARI/GP checks](../tests/check_hecke.gp) · [Evidence labels](../CONTRIBUTING.md#evidence)

The first calculation gives an argument for an ordinary realization of **PSL₂(729)** over ℚ. We record it as **reported**, pending independent review. We make no claim of priority. The second calculation tests potential images in dimension three. Those two groups stay on the search list.

## Level 83

Use weight two, trivial character and prime level 83. Set $V=S_2^{\mathrm{new}}(\Gamma_0(83))$ and $T=T_2$. We obtain $\dim V=7$ and

$$
\begin{aligned}
\det(yI-T)&=(y+1)g(y),\\
g(y)&=y^6-y^5-9y^4+7y^3+20y^2-12y-8,\\
10T_5&=36I+4T-105T^2-4T^3+58T^4+2T^5-7T^6.
\end{aligned}
$$

The [script](../tests/check_hecke.gp) checks both matrix identities using PARI's [newform space](https://pari.math.u-bordeaux.fr/dochtml/html-stable/Modular_forms.html#mfinit) and again on the plus part of cuspidal [modular symbols](https://pari.math.u-bordeaux.fr/dochtml/html-stable/Modular_symbols.html#msinit). At this prime level the weight-two oldspace is zero.

**Coefficient field.** Modulo 3 the polynomial $g$ becomes the irreducible sextic $h=y^6+2y^5+y^3+2y^2+1$. Thus $g$ is irreducible over ℚ. Choose a root $\alpha$ in characteristic zero. Its $T$-eigenline is simple and defined over $K=\mathbb Q(\alpha)$. All Hecke operators are rational and commute with $T$, so they act on that line by elements of $K$. The normalized newform on the line has $a_2=\alpha$, hence its coefficient field is exactly $K$.

The reduction of $g$ is separable, so 3 does not divide the discriminant of the power basis. The prime above 3 has residue field $k=\mathbb F_3[y]/(h)$ of size 729. Write $r$ for the class of $y$. Reducing the $T_5$ identity gives

$$
\bar a_2=r,\qquad \bar a_5=r^5+r^4+2r^2+r+1.
$$

**Galois input.** Use the newform representation theorem recalled in [Dieulefait, Florit and Vila, §1, pp. 1–2](https://doi.org/10.3390/math10122048). See also [Zywina, equation (1.1)](https://arxiv.org/pdf/1508.07916#page=1) for the normalization. Reducing at the prime above 3 gives a continuous representation over $k$, unramified away from 3 and 83. The characteristic polynomial at a good prime $\ell$ is $X^2-\bar a_\ell X+\ell$. The determinant is the mod-3 cyclotomic character. Both elements of $\mathbb F_3^\times$ are squares in $k$ since $729\equiv1\pmod4$. The projective image $H$ therefore lies in $\mathrm{PSL}_2(k)$.

**Two orders suffice.** At 2 and 5 the discriminants are nonzero. The Frobenius matrices are conjugate over $k$ to the companion matrices

$$
M_\ell=\begin{pmatrix}\bar a_\ell&-\ell\\1&0\end{pmatrix}.
$$

The first positive powers giving scalar matrices are **365 at 2** and **364 at 5**. These coprime orders imply $132860\mid\lvert H\rvert$. By [Dickson's classification as stated in Giudici, Theorem 2.2](https://arxiv.org/pdf/math/0703685#page=4), no proper maximal subgroup qualifies.

| Possible subgroup | Exclusion |
| --- | --- |
| Point stabilizer | Its order $729\cdot364$ is prime to 5. |
| Dihedral | Order at most 730. |
| Subfield | The largest possibility, PGL₂(27), has order 19,656. |
| Exceptional | Order at most 60. |

Thus $H=\mathrm{PSL}_2(729)$. The fixed field of the kernel of the projective representation gives the ordinary realization. This argument supplies neither an SL₂ lift nor a regular realization over ℚ(t).

## Level 88

**Status of the calculation.** We checked what follows from three entries of [van Geemen, van der Kallen, Top and Verberkmoes, Table 2, p. 170](https://www.math.rug.nl/~top/vGvdKTV.pdf#page=8). [Dieulefait, Florit and Vila, §4, Lemma 3 and Theorem 8](https://doi.org/10.3390/math10122048) use the level-88 system for a different residual prime, 5. The following computations are tests for 11 and 13.

With $z^2=-7$, read the column at level 88 as

$$
a_3=-1+z,\qquad a_5=-4-2z,\qquad a_7=1-2z.
$$

If a representation has Frobenius polynomials $X^3-a_\ell X^2+\ell\overline{a_\ell}X-\ell^3$, twisting by the inverse cyclotomic character gives the characteristic polynomials

$$
X^3-(a_\ell/\ell)X^2+(\overline{a_\ell}/\ell)X-1,
$$

where conjugation sends $z$ to $-z$. Reduce first at $z=2$ in 𝔽₁₁ and then at a root of $z^2+7$ in 𝔽₁₆₉. All four cubics used below are separable. The script checks the orders of their companion matrices.

| Desired image | First Frobenius order | Second Frobenius order |
| --- | --- | --- |
| SL₃(11) = PSL₃(11) | 120 at 3 | 133 at 5 |
| SU₃(13) = PSU₃(13) | 157 at 3 | 56 at 7 |

Both centers are trivial. The orders would force surjectivity **once containment in the indicated group has been proved**.

For PSL₃(11), the [GAP character table library](https://www.math.rwth-aachen.de/~Thomas.Breuer/ctbllib/ctbltoc/data/L3%2811%29.html) lists maximal subgroup orders 1,597,200 (twice), 1,320, 600, 399 and 168. None is divisible by both 120 and 133. One can reproduce the list in GAP with `List(MaximalSubgroupClassReps(PSL(3,11)),Size);`.

For $G=\mathrm{SU}_3(13)$, let $H\le G$ contain elements of orders 157 and 56. A Sylow 157-subgroup $P$ has order 157 since $\lvert G\rvert=811273008$. A generator acts irreducibly over $\mathbb F_{13^2}$ since $13^2$ has order three modulo 157. Its centralizer in the full linear group is the multiplicative group of $\mathbb F_{13^6}$. Any nonscalar element of this field acts irreducibly, as the extension degree is prime.

For such a centralizing element in $G$, raising eigenvalues to the power $-13$ permutes them by unitarity. The square of this permutation is the three-cycle induced by $13^2$, so its cube is the identity. Eigenvalue orders therefore divide $13^3+1$. Determinant one also makes them divide $13^4+13^2+1$. The gcd is 157. The only scalar in $G$ is the identity. Thus $C_G(P)=P$, and the normalizer acts through the three field automorphisms over $\mathbb F_{13^2}$.

Consequently $\lvert N_H(P)\rvert$ is 157 or 471. Enumerating the divisors of $\lvert G\rvert$ that are multiples of $157\cdot56$ and satisfy $[H:N_H(P)]\equiv1\pmod{157}$ leaves only indices $[G:H]=1,3$. Index three is impossible because a nontrivial coset action would embed this simple group in $S_3$.

**What still needs checking.** A short table alone cannot determine the field of all Hecke eigenvalues. Verify the simultaneous eigensystem, its field and normalization, then document the theorem attaching the required representations over ℚ at 11 and 13. At 13, also justify descent to the finite unitary group. Neither the table nor the four matrix orders alone proves these global inputs. We have made no realization entry from level 88.

## Reproduction

From the repository root, with PARI/GP installed, run

```sh
gp -q -f -s 256M tests/check_hecke.gp
```

The expected last line is `PASS: Hecke arithmetic checks`. The script was tested with PARI/GP 2.15.4. It uses exact arithmetic and requires no downloaded tables. The level-88 entries are transcribed inputs. The program does not reconstruct them from cohomology or verify the external representation theorems.

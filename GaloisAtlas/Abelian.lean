module

public import GaloisAtlas.Basic
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.PrimesCongruentOne
import Mathlib.Data.ZMod.QuotientRing
import Mathlib.Algebra.Group.Pi.Units

/-!
# Finite abelian groups over the rationals

Decompose into cyclic factors. Use a distinct prime congruent to one modulo the
product of their orders for each factor. The Chinese remainder theorem then exhibits
the group as a quotient of a single cyclotomic Galois group.
-/

public section

namespace GaloisAtlas

private theorem cyclic_quotient {p n : ℕ} (hp : p.Prime) (hn : n ∣ p - 1) :
    ∃ f : (ZMod p)ˣ →* Multiplicative (ZMod n), Function.Surjective f := by
  have : Fact p.Prime := ⟨hp⟩
  have hd : n ∣ Nat.card (ZMod p)ˣ := by
    rwa [Nat.card_eq_fintype_card, ZMod.card_units_eq_totient, Nat.totient_prime hp]
  let e := (zmodCyclicMulEquiv (G := (ZMod p)ˣ) inferInstance).symm
  let f := AddMonoidHom.toMultiplicative (ZMod.castHom hd (ZMod n)).toAddMonoidHom
  have hs : Function.Surjective f := ZMod.castHom_surjective hd
  exact ⟨f.comp e.toMonoidHom, hs.comp e.surjective⟩

/-- Cyclotomic extensions realize the full unit group. -/
theorem realizable_units (N : ℕ) (h : 0 < N) : Realizable ℚ (ZMod N)ˣ := by
  have : NeZero N := ⟨h.ne'⟩
  let L := CyclotomicField N ℚ
  have : IsCyclotomicExtension {N} ℚ L := CyclotomicField.isCyclotomicExtension N ℚ
  have := IsCyclotomicExtension.isGalois {N} ℚ L
  have := IsCyclotomicExtension.finiteDimensional {N} ℚ L
  exact Realizable.of_extension
    (IsCyclotomicExtension.autEquivPow L (Polynomial.cyclotomic.irreducible_rat h))

/-- The abelian case of the inverse Galois problem over ℚ. -/
theorem realizable_abelian (G : Type*) [CommGroup G] [Finite G] : Realizable ℚ G := by
  classical
  obtain ⟨ι, _, n, hn, ⟨a⟩⟩ := CommGroup.equiv_prod_multiplicative_zmod_of_finite G
  have hd : 0 < ∏ i, n i := Finset.prod_pos fun i _ ↦ Nat.zero_lt_of_lt (hn i)
  let S := {p : ℕ | p.Prime ∧ p ≡ 1 [MOD ∏ i, n i]}
  have : Infinite S := (Nat.infinite_setOfPred_prime_modEq_one hd.ne').to_subtype
  let j := ((Fintype.equivFin ι).toEmbedding.trans Fin.valEmbedding).trans
    (Infinite.natEmbedding S)
  let p (i : ι) := (j i).val
  have hp (i : ι) : (p i).Prime := (j i).property.1
  have cop : Pairwise (Function.onFun Nat.Coprime p) := by
    intro i k hik
    exact (Nat.coprime_primes (hp i) (hp k)).mpr fun h ↦ hik (j.injective (Subtype.ext h))
  have hn' (i : ι) : n i ∣ p i - 1 :=
    (Finset.dvd_prod_of_mem n (Finset.mem_univ i)).trans
      ((Nat.modEq_iff_dvd' (hp i).one_lt.le).mp (j i).property.2.symm)
  choose f hf using fun i ↦ cyclic_quotient (hp i) (hn' i)
  let b := (Units.mapEquiv (ZMod.prodEquivPi p cop).toMulEquiv).trans MulEquiv.piUnits
  have r := realizable_units _ (Finset.prod_pos (s := Finset.univ) fun i _ ↦ (hp i).pos)
  apply (realizable_congr a).mpr
  refine ((realizable_congr b).mp r).map
    (MonoidHom.pi fun i ↦ (f i).comp (Pi.evalMonoidHom _ i)) ?_
  intro y
  choose x hx using fun i ↦ hf i (y i)
  exact ⟨x, funext hx⟩

end GaloisAtlas

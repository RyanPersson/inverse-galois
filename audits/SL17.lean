import TruthMines.InverseGaloisOverQ
import GaloisAtlas.Projective

/-!
Run in the TruthMines environment with the four atlas modules built from
source on the same toolchain. See docs/sl2-17.md for the reproduction commands.
-/

open GaloisAtlas Matrix TruthMines.InverseGaloisOverQ

#print axioms f18_irreducible
#print axioms finrank_rat_M4896
#print axioms m4896_isGalois
#print axioms m4896_galoisGroup_mulEquiv_sl2f17
#print axioms exists_galois_extension_rat_sl2f17

/-- Match the atlas convention for an ordinary finite Galois realization. -/
theorem sl17_ordinary : Realizable ℚ (SpecialLinearGroup (Fin 2) (ZMod 17)) := by
  obtain ⟨L, F, A, dim, gal, e⟩ := exists_galois_extension_rat_sl2f17
  exact ⟨L, F, A, dim, gal, e⟩

/-- The twist gives existence. It need not return the original tower. -/
theorem sl17_totally_real : TotallyRealRealizable (SpecialLinearGroup (Fin 2) (ZMod 17)) := by
  let : Fact (Nat.Prime 17) := ⟨by decide⟩
  exact Realizable.totallyReal_sl2_prime (p := 17) (by decide) sl17_ordinary

/-- The actual degree-2448 subfield in the explicit tower is totally real. -/
theorem sl17_projective_layer_real : NumberField.IsTotallyReal L2448 := by
  let := m4896_isGalois
  obtain ⟨e⟩ := m4896_galoisGroup_mulEquiv_sl2f17
  exact isTotallyReal_sl2_subfield (F := ZMod 17) (M := M4896) (by decide) e L2448
    (by rw [finrank_L2448_M4896])

/-- Restriction from the explicit tower is exactly the projective quotient
after identification of the two Galois groups. -/
theorem sl17_compatible (e : (M4896 ≃ₐ[ℚ] M4896) ≃* SpecialLinearGroup (Fin 2) (ZMod 17)) :
    (∃ (_ : Fact ((f18.map (algebraMap ℚ M4896)).Splits))
      (i : f18.Gal ≃* ProjectiveSpecialLinearGroup (Fin 2) (ZMod 17)),
        ∀ σ, i (Polynomial.Gal.restrict f18 M4896 σ) = QuotientGroup.mk (e σ)) ∧
      NumberField.IsTotallyReal f18.SplittingField := by
  let := m4896_isGalois
  refine psl2_quotient_of_central_fixed_root (M := M4896) (F := ZMod 17)
    (by decide) (by rw [Nat.card_zmod]; decide) e f18_irreducible f18_monic
    (by rw [f18_natDegree]; decide) a18M aeval_a18M_f18 ?_
  intro g hg
  rw [a18M, IsScalarTower.algebraMap_apply K18 L2448 M4896]
  exact sl2_center_fixes_subfield (F := ZMod 17) (M := M4896) (by decide) e L2448
    (by rw [finrank_L2448_M4896]) g hg _

/-- Recognize the actual polynomial's splitting field using the tower.
This route is independent of the PARI/GP calculation. -/
theorem psl17_splitting_field :
    Realizes f18 (ProjectiveSpecialLinearGroup (Fin 2) (ZMod 17)) ∧
      NumberField.IsTotallyReal f18.SplittingField := by
  obtain ⟨e⟩ := m4896_galoisGroup_mulEquiv_sl2f17
  obtain ⟨⟨_, i, _⟩, h⟩ := sl17_compatible e
  exact ⟨⟨f18_irreducible.separable, ⟨i⟩⟩, h⟩

#print axioms sl17_compatible
#print axioms psl17_splitting_field
#print axioms sl17_projective_layer_real
#print axioms sl17_ordinary
#print axioms sl17_totally_real

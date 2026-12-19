import Solution

/-!
Use the external project's pinned toolchain and build the Solution target.
The challenge declares a theorem with the same name and an admitted proof.
-/

#print axioms Sl2F23Galois.sl2_f23_isRealizable
#print axioms Sl2F23Galois.Targets.sl2_f23_isRealizable_from_targets
#print axioms Sl2F23Galois.Targets.psl2_f23_isRealizable
#print axioms Sl2F23Galois.Targets.f23_splittingField_galoisGroup
#print axioms Sl2F23Galois.Targets.f23_splittingField_isTotallyReal
#print axioms Sl2F23Galois.Targets.f23_irreducible

/-- Restate the result with the finite degree and isomorphism orientation used by the atlas. -/
theorem sl23_finite :
    ∃ (L : Type) (_ : Field L) (_ : Algebra ℚ L) (_ : FiniteDimensional ℚ L) (_ : IsGalois ℚ L),
      Nonempty (Gal(L/ℚ) ≃* Matrix.SpecialLinearGroup (Fin 2) (ZMod 23)) := by
  obtain ⟨⟨L, F, A, gal, e⟩⟩ := Sl2F23Galois.sl2_f23_isRealizable.exists_realization
  let : Finite Gal(L/ℚ) := Finite.of_equiv _ e.toEquiv
  exact ⟨L, F, A, IsGalois.finiteDimensional_of_finite ℚ L, gal, ⟨e.symm⟩⟩

#print axioms sl23_finite

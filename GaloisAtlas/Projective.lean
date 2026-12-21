module

public import GaloisAtlas.RealTwist
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2

/-!
# Recognizing the projective splitting field in an SL₂ realization

A nonrational root fixed by the center has a full PSL₂ orbit action on its
conjugates, by simplicity. This identifies the polynomial's Galois group
without an order computation or a classification of permutation groups.
-/

@[expose] public section

namespace GaloisAtlas

open Matrix Polynomial

/-- An irreducible monic polynomial of degree greater than one with a root
fixed by the center of an SL₂ extension has totally real splitting field
with group PSL₂. Restriction to the splitting field agrees with the central quotient.
The characteristic is odd and the field size at least four. -/
theorem psl2_quotient_of_central_fixed_root
    {F : Type*} [Field F] (h2 : (2 : F) ≠ 0) (hF : 4 ≤ Nat.card F)
    {M : Type*} [Field M] [Algebra ℚ M] [FiniteDimensional ℚ M] [IsGalois ℚ M]
    (e : (M ≃ₐ[ℚ] M) ≃* SpecialLinearGroup (Fin 2) F)
    {f : ℚ[X]} (hf : Irreducible f) (hm : f.Monic) (hd : 1 < f.natDegree)
    (a : M) (ha : aeval a f = 0)
    (hc : ∀ g : M ≃ₐ[ℚ] M, e g ∈ Subgroup.center _ → g a = a) :
    (∃ (_ : Fact ((f.map (algebraMap ℚ M)).Splits))
      (i : f.Gal ≃* ProjectiveSpecialLinearGroup (Fin 2) F),
        ∀ σ, i (Gal.restrict f M σ) = QuotientGroup.mk (e σ)) ∧
      NumberField.IsTotallyReal f.SplittingField := by
  have hmin := minpoly.eq_of_irreducible_of_monic hf ha hm
  let : Fact ((f.map (algebraMap ℚ M)).Splits) :=
    ⟨by rw [hmin]; exact IsGalois.splits ℚ a⟩
  -- A central element fixing a fixes its entire orbit.
  have central (g : M ≃ₐ[ℚ] M) (hg : e g ∈ Subgroup.center _) :
      Gal.restrict f M g = 1 := by
    apply Gal.galActionHom_injective f M
    rw [map_one]
    ext x
    have hx := (mem_rootSet.mp x.property).2
    have he := (congrArg (aeval x.val) hmin).symm.trans hx
    obtain ⟨σ, hσ⟩ := minpoly.exists_algEquiv_of_root' (Algebra.IsAlgebraic.isAlgebraic a) he
    have hcomm : σ * g = g * σ := e.injective (by
      rw [map_mul, map_mul, Subgroup.mem_center_iff.mp hg (e σ)])
    rw [Gal.galActionHom_restrict]
    change g x.val = x.val
    rw [← hσ]
    exact (DFunLike.congr_fun hcomm a).symm.trans (congrArg σ (hc g hg))
  constructor
  · let ρ := (Gal.restrict f M).comp e.symm.toMonoidHom
    have hρ : Function.Surjective ρ := (Gal.restrict_surjective f M).comp e.symm.surjective
    have hker : Subgroup.center _ ≤ ρ.ker := by
      intro g hg
      exact central (e.symm g) (by rwa [e.apply_symm_apply])
    let π := QuotientGroup.lift _ ρ hker
    have hπ : Function.Surjective π :=
      QuotientGroup.lift_surjective_of_surjective _ ρ hρ hker
    let := ProjectiveSpecialLinearGroup.rank_two_simple hF
    have hinj : Function.Injective π := by
      rw [← MonoidHom.ker_eq_bot_iff]
      refine (Subgroup.Normal.eq_bot_or_eq_top π.ker).resolve_right ?_
      intro htop
      -- Trivial action would force the original root to be rational.
      have hall : ∀ σ : f.Gal, σ = 1 := by
        intro σ
        obtain ⟨x, rfl⟩ := hπ σ
        exact MonoidHom.mem_ker.mp (htop.symm ▸ Subgroup.mem_top x)
      have hrat : a ∈ Set.range (algebraMap ℚ M) := by
        apply (IsGalois.mem_range_algebraMap_iff_fixed a).mpr
        intro σ
        have hs := Gal.restrict_smul σ (⟨a, mem_rootSet.mpr ⟨hf.ne_zero, ha⟩⟩ : f.rootSet M)
        rw [hall (Gal.restrict f M σ), one_smul] at hs
        exact hs.symm
      obtain ⟨r, rfl⟩ := hrat
      rw [hmin, minpoly.eq_X_sub_C, natDegree_X_sub_C] at hd
      exact lt_irrefl _ hd
    let j := MulEquiv.ofBijective π ⟨hinj, hπ⟩
    refine ⟨inferInstance, j.symm, fun σ ↦ j.symm_apply_eq.mpr ?_⟩
    change Gal.restrict f M σ = ρ (e σ)
    simp [ρ]
  · let := Algebra.IsAlgebraic.tower_top (K := ℚ) (A := M) f.SplittingField
    apply isTotallyReal_of_square_one_fixes (M := M) f.SplittingField
    intro g hg x
    have h := central g (sl2_mem_center_of_square_one h2 (e g) (by rw [← map_mul, hg, map_one]))
    change g.restrictNormal f.SplittingField = 1 at h
    rw [← AlgEquiv.restrictNormal_commutes, h]
    rfl

end GaloisAtlas

module

public import GaloisAtlas.Basic
public import Mathlib.GroupTheory.Commutator.Basic

/-! # Finite embedding problems with a prescribed quotient field -/

@[expose] public section

namespace GaloisAtlas

/-- The kernel of `π` is the prescribed normal subgroup. -/
structure EmbeddingProblem (K E G : Type*) [Field K] [Group E] [Group G] [Finite E] where
  π : E →* G
  surj : Function.Surjective π
  ρ : AbsoluteGroup K →* G
  continuous : ContinuousDiscrete ρ
  onto : Function.Surjective ρ

namespace EmbeddingProblem

variable {K E G : Type*} [Field K] [Group E] [Group G] [Finite E] (P : EmbeddingProblem K E G)

/-- A continuous lift may have image strictly smaller than the desired group. -/
def Weak (σ : AbsoluteGroup K →* E) : Prop :=
  ContinuousDiscrete σ ∧ P.π.comp σ = P.ρ

/-- A proper solution hits the whole extension group. -/
def Proper (σ : AbsoluteGroup K →* E) : Prop :=
  P.Weak σ ∧ Function.Surjective σ

open scoped commutatorElement in
/-- A weak solution of a central embedding problem is proper if the extension
group is perfect. Every element differs from a lift by a central element,
so every commutator belongs to the image. -/
theorem proper_of_weak_of_central {σ : AbsoluteGroup K →* E} (hw : P.Weak σ)
    (hc : P.π.ker ≤ Subgroup.center E) (hp : commutator E = ⊤) : P.Proper σ := by
  refine ⟨hw, ?_⟩
  rw [← MonoidHom.range_eq_top, ← top_le_iff, ← hp, commutator_eq_closure, Subgroup.closure_le]
  have lift (x : E) : ∃ a, ∃ z ∈ Subgroup.center E, x = σ a * z := by
    obtain ⟨a, ha⟩ := P.onto (P.π x)
    have hx : P.π (σ a) = P.π x := (DFunLike.congr_fun hw.2 a).trans ha
    refine ⟨a, (σ a)⁻¹ * x, hc ?_, by simp⟩
    rw [MonoidHom.mem_ker, map_mul, map_inv, hx, inv_mul_cancel]
  rintro _ ⟨x, y, rfl⟩
  obtain ⟨a, z, hz, rfl⟩ := lift x
  obtain ⟨b, w, hw', rfl⟩ := lift y
  have h₁ : Commute z (σ b * w) := (Subgroup.mem_center_iff.mp hz _).symm
  have h₂ : Commute (σ a) w := Subgroup.mem_center_iff.mp hw' _
  refine ⟨⁅a, b⁆, ?_⟩
  rw [map_commutatorElement, commutatorElement_mul_left_eq_conj_mul, h₁.commutator_eq,
    mul_one, mul_inv_cancel, one_mul, commutatorElement_mul_right_eq_mul_conj, h₂.commutator_eq,
    mul_one, mul_inv_cancel_right]

theorem realizable_of_proper {σ : AbsoluteGroup K →* E} (h : P.Proper σ) :
    Realizable K E :=
  realizable_iff_surjection.mpr ⟨σ, h.1.1, h.2⟩

end EmbeddingProblem

end GaloisAtlas

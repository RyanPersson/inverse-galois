module

public import GaloisAtlas.Basic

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

theorem realizable_of_proper {σ : AbsoluteGroup K →* E} (h : P.Proper σ) :
    Realizable K E :=
  realizable_iff_surjection.mpr ⟨σ, h.1.1, h.2⟩

end EmbeddingProblem

end GaloisAtlas

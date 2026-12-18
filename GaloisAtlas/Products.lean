module

public import GaloisAtlas.Basic
public import Mathlib.FieldTheory.LinearDisjoint
public import Mathlib.GroupTheory.Goursat

/-! # Two sufficient conditions for a product realization -/

@[expose] public section

namespace GaloisAtlas

variable {K E G H : Type*} [Field K] [Field E] [Algebra K E] [Group G] [Group H]

/-- The compositum of two linearly disjoint finite Galois extensions realizes the product. -/
theorem realizable_prod_of_linearDisjoint (A B : IntermediateField K E)
    [FiniteDimensional K A] [FiniteDimensional K B] [IsGalois K A] [IsGalois K B]
    (a : Gal(A/K) ≃* G) (b : Gal(B/K) ≃* H) (hd : A.LinearDisjoint B) :
    Realizable K (G × H) := by
  have h : Function.Bijective (A.restrictNormalHomSupProd B) := by
    rw [Nat.bijective_iff_injective_and_card]
    refine ⟨A.restrictNormalHomSupProd_injective B, ?_⟩
    rw [Nat.card_prod, IsGalois.card_aut_eq_finrank, IsGalois.card_aut_eq_finrank,
      IsGalois.card_aut_eq_finrank, hd.finrank_sup]
  exact Realizable.of_extension ((MulEquiv.ofBijective _ h).trans (a.prodCongr b))

/-- Every isomorphism between quotients of the two groups has trivial source. -/
def NoCommonQuotient (G H : Type*) [Group G] [Group H] : Prop :=
  ∀ (M : Subgroup G) (N : Subgroup H) [M.Normal] [N.Normal],
    (G ⧸ M ≃* H ⧸ N) → Subsingleton (G ⧸ M)

/-- By Goursat, compatible images come for free when the groups share no
nontrivial quotient. The two maps may have the same source. -/
theorem NoCommonQuotient.surjective_prod {D : Type*} [Group D] (h : NoCommonQuotient G H)
    {f : D →* G} {g : D →* H} (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (f.prod g) := by
  let I := (f.prod g).range
  have h₁ : Function.Surjective (Prod.fst ∘ I.subtype) := by
    intro x
    obtain ⟨d, hd⟩ := hf x
    exact ⟨⟨_, d, rfl⟩, hd⟩
  have h₂ : Function.Surjective (Prod.snd ∘ I.subtype) := by
    intro y
    obtain ⟨d, hd⟩ := hg y
    exact ⟨⟨_, d, rfl⟩, hd⟩
  have := Subgroup.normal_goursatFst h₁
  have := Subgroup.normal_goursatSnd h₂
  obtain ⟨e, -⟩ := Subgroup.goursat_surjective h₁ h₂
  have ht := QuotientGroup.subgroup_eq_top_of_subsingleton _ (h _ _ e)
  rintro ⟨x, y⟩
  obtain ⟨d, rfl⟩ := hg y
  have hm : x * (f d)⁻¹ ∈ I.goursatFst := by rw [ht]; exact Subgroup.mem_top _
  have hp := I.mul_mem (Subgroup.mem_goursatFst.mp hm) (show (f d, g d) ∈ I from ⟨d, rfl⟩)
  change (x, g d) ∈ I
  simpa using hp

/-- Only ordinary realizations are required under this group-theoretic hypothesis. -/
theorem Realizable.prod (h₁ : Realizable K G) (h₂ : Realizable K H) (h : NoCommonQuotient G H) :
    Realizable K (G × H) := by
  obtain ⟨f, cf, hf⟩ := realizable_iff_surjection.mp h₁
  obtain ⟨g, cg, hg⟩ := realizable_iff_surjection.mp h₂
  let : TopologicalSpace G := ⊥
  let : TopologicalSpace H := ⊥
  let : DiscreteTopology G := ⟨rfl⟩
  let : DiscreteTopology H := ⟨rfl⟩
  refine realizable_iff_surjection.mpr ⟨f.prod g, ?_, h.surjective_prod hf hg⟩
  have c : Continuous (f.prod g) := (show Continuous f from cf).prodMk (show Continuous g from cg)
  unfold ContinuousDiscrete
  rw [← DiscreteTopology.eq_bot (α := G × H)]
  exact c

end GaloisAtlas

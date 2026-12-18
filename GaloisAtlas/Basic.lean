module

public import Mathlib.FieldTheory.Galois.Infinite
public import Mathlib.FieldTheory.Galois.Profinite
public import Mathlib.FieldTheory.IsSepClosed

/-!
# Realizability and the absolute Galois group

The extension in the existential definition lives in the same universe as the base.
`Realizable.of_extension` allows witnesses in any universe. We use a separable closure
for the absolute Galois group so that the extension remains Galois over imperfect fields.
-/

@[expose] public section

namespace GaloisAtlas

universe u

variable (K : Type u) [Field K] (G : Type*) [Group G]

/-- An ordinary finite Galois realization, with no conditions on ramification. -/
def Realizable : Prop :=
  ∃ (L : Type u) (_ : Field L) (_ : Algebra K L) (_ : FiniteDimensional K L)
    (_ : IsGalois K L), Nonempty (Gal(L/K) ≃* G)

/-- Automorphisms of a separable closure, with the Krull topology. -/
abbrev AbsoluteGroup := Gal(SeparableClosure K/K)

/-- A finite target is always given its discrete topology, irrespective of other instances. -/
def ContinuousDiscrete {A B : Type*} [TopologicalSpace A] (f : A → B) : Prop :=
  @Continuous A B _ ⊥ f

variable {K G} {H : Type*} [Group H]

/-- Move any realization into a fixed separable closure. -/
theorem Realizable.of_extension {L : Type*} [Field L] [Algebra K L] [FiniteDimensional K L]
    [IsGalois K L] (e : Gal(L/K) ≃* G) : Realizable K G := by
  let i : L →ₐ[K] SeparableClosure K := IsSepClosed.lift
  let a := i.equivFieldRange
  exact ⟨i.fieldRange, inferInstance, inferInstance, a.toLinearEquiv.finiteDimensional,
    IsGalois.of_algEquiv a, ⟨a.symm.autCongr.trans e⟩⟩

/-- Finite Galois extensions correspond to open normal subgroups. -/
theorem realizable_iff_surjection :
    Realizable K G ↔ ∃ ρ : AbsoluteGroup K →* G,
      ContinuousDiscrete ρ ∧ Function.Surjective ρ := by
  constructor
  · rintro ⟨L, _, _, _, _, ⟨e⟩⟩
    let i : L →ₐ[K] SeparableClosure K := IsSepClosed.lift
    let a := i.equivFieldRange
    let := a.toLinearEquiv.finiteDimensional
    let := IsGalois.of_algEquiv a
    let b := a.symm.autCongr.trans e
    refine ⟨b.toMonoidHom.comp (AlgEquiv.restrictNormalHom i.fieldRange), ?_,
      b.surjective.comp (AlgEquiv.restrictNormalHom_surjective _)⟩
    let : TopologicalSpace G := ⊥
    exact (continuous_of_discreteTopology (f := b)).comp
      (InfiniteGalois.restrictNormalHom_continuous i.fieldRange)
  · rintro ⟨ρ, hc, hs⟩
    let : TopologicalSpace G := ⊥
    let : DiscreteTopology G := ⟨rfl⟩
    have hopen : IsOpen (ρ.ker : Set (AbsoluteGroup K)) :=
      (isOpen_discrete ({1} : Set G)).preimage (show Continuous ρ from hc)
    let N : ClosedSubgroup (AbsoluteGroup K) :=
      ⟨ρ.ker, isClosed_singleton.preimage (show Continuous ρ from hc)⟩
    let : N.toSubgroup.Normal := ρ.normal_ker
    let L := IntermediateField.fixedField N.toSubgroup
    have hfin : FiniteDimensional K L := by
      rw [← InfiniteGalois.isOpen_iff_finite, show L.fixingSubgroup = N.toSubgroup from
        InfiniteGalois.fixingSubgroup_fixedField N]
      exact hopen
    exact ⟨L, inferInstance, inferInstance, hfin, inferInstance,
      ⟨(InfiniteGalois.normalAutEquivQuotient N).symm.trans
        (QuotientGroup.quotientKerEquivOfSurjective ρ hs)⟩⟩

/-- A surjection out of a realized group gives another realization. -/
theorem Realizable.map (h : Realizable K G) (π : G →* H) (hs : Function.Surjective π) :
    Realizable K H := by
  obtain ⟨ρ, hc, hr⟩ := realizable_iff_surjection.mp h
  let : TopologicalSpace G := ⊥
  let : TopologicalSpace H := ⊥
  let : DiscreteTopology G := ⟨rfl⟩
  exact realizable_iff_surjection.mpr ⟨π.comp ρ,
    (continuous_of_discreteTopology (f := π)).comp (show Continuous ρ from hc), hs.comp hr⟩

theorem Realizable.quotient (h : Realizable K G) (N : Subgroup G) [N.Normal] :
    Realizable K (G ⧸ N) :=
  h.map (QuotientGroup.mk' N) (QuotientGroup.mk'_surjective N)

theorem realizable_congr (e : G ≃* H) : Realizable K G ↔ Realizable K H :=
  ⟨fun h ↦ h.map e.toMonoidHom e.surjective, fun h ↦ h.map e.symm.toMonoidHom e.symm.surjective⟩

end GaloisAtlas

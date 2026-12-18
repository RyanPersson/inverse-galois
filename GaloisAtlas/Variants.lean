module

public import GaloisAtlas.Basic
public import Mathlib.FieldTheory.RatFunc.Basic
public import Mathlib.FieldTheory.PolynomialGaloisGroup
public import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex

/-! # Refinements of ordinary realizability -/

@[expose] public section

namespace GaloisAtlas

universe u

/-- A regular realization over one variable, with no new algebraic constants. -/
def RegularRealizable (K : Type u) [Field K] (G : Type*) [Group G] : Prop :=
  ∃ (L : Type u) (_ : Field L) (_ : Algebra K L) (_ : Algebra (RatFunc K) L)
    (_ : IsScalarTower K (RatFunc K) L) (_ : FiniteDimensional (RatFunc K) L)
    (_ : IsGalois (RatFunc K) L),
    (∀ x : L, IsAlgebraic K x → x ∈ Set.range (algebraMap K L)) ∧
      Nonempty (Gal(L/RatFunc K) ≃* G)

/-- Require a totally real witness over the rationals. -/
def TotallyRealRealizable (G : Type*) [Group G] : Prop :=
  ∃ (L : Type) (_ : Field L) (_ : Algebra ℚ L) (_ : FiniteDimensional ℚ L)
    (_ : IsGalois ℚ L) (_ : NumberField.IsTotallyReal L), Nonempty (Gal(L/ℚ) ≃* G)

/-- A given separable polynomial realizes the group via its splitting field. -/
def Realizes {K : Type*} [Field K] (p : Polynomial K) (G : Type*) [Group G] : Prop :=
  p.Separable ∧ Nonempty (p.Gal ≃* G)

variable {K G : Type*} [Field K] [Group G]

theorem TotallyRealRealizable.realizable (h : TotallyRealRealizable G) : Realizable ℚ G := by
  obtain ⟨L, _, _, _, _, _, e⟩ := h
  exact ⟨L, inferInstance, inferInstance, inferInstance, inferInstance, e⟩

theorem Realizes.realizable {p : Polynomial K} (h : Realizes p G) : Realizable K G := by
  have : IsGalois K p.SplittingField := IsGalois.of_separable_splitting_field h.1
  exact Realizable.of_extension (K := K) (L := p.SplittingField) h.2.some

end GaloisAtlas

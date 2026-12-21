import GaloisAtlas

open GaloisAtlas
#print axioms realizable_iff_surjection
#print axioms Realizable.quotient
#print axioms realizable_congr
#print axioms realizable_prod_of_linearDisjoint
#print axioms Realizable.prod
#print axioms EmbeddingProblem.realizable_of_proper
#print axioms EmbeddingProblem.proper_of_weak_of_central
#print axioms TotallyRealRealizable.realizable
#print axioms Realizes.realizable
#print axioms realizable_abelian
#print axioms Realizable.totallyReal_of_central_involutions
#print axioms Realizable.totallyReal_sl2
#print axioms Realizable.totallyReal_sl2_prime
#print axioms isTotallyReal_sl2_subfield
#print axioms psl2_quotient_of_central_fixed_root
#print axioms tame_relation_split_four

example (h : Realizable ℚ (Matrix.SpecialLinearGroup (Fin 2) (ZMod 17))) :
    TotallyRealRealizable (Matrix.SpecialLinearGroup (Fin 2) (ZMod 17)) := by
  let : Fact (Nat.Prime 17) := ⟨by decide⟩
  exact Realizable.totallyReal_sl2_prime (p := 17) (by decide) h

example (h : Realizable ℚ (Matrix.SpecialLinearGroup (Fin 2) (ZMod 23))) :
    TotallyRealRealizable (Matrix.SpecialLinearGroup (Fin 2) (ZMod 23)) := by
  let : Fact (Nat.Prime 23) := ⟨by decide⟩
  exact Realizable.totallyReal_sl2_prime (p := 23) (by decide) h

-- At 11 the lift of Frobenius must interchange the two eigenlines.
example (S : Matrix (Fin 2) (Fin 2) (ZMod 17)) :
    let T := Matrix.diagonal ![(4 : ZMod 17), -4]
    S * T = T ^ 11 * S ↔ S 0 0 = 0 ∧ S 1 1 = 0 := by
  let : Fact (Nat.Prime 17) := ⟨by decide⟩
  simpa using tame_relation_split_four (r := (4 : ZMod 17)) (q := 11)
    (by decide) (by decide) (by decide) S

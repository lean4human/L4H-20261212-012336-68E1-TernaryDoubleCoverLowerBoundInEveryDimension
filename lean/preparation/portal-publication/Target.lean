import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ,
    let ProperBox := { sides : Fin d → Finset (Fin 3) //
      ∀ i : Fin d, (sides i).Nonempty ∧ sides i ≠ Finset.univ }
    ∀ boxes : Multiset ProperBox,
      (∀ x : Fin d → Fin 3,
        boxes.countP (fun box => x ∈ Fintype.piFinset box.val) = 2) →
      2 ^ d ≤ boxes.card

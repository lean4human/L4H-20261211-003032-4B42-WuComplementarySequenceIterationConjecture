import Mathlib

def wishpool_target_prop : Prop :=
  ∀ P : Nat → Prop,
    let positiveP : Set Nat := {m | 0 < m ∧ P m}
    let positiveNotP : Set Nat := {m | 0 < m ∧ ¬ P m}
    let fP : Nat → Nat := fun n => Nat.nth positiveP (n - 1)
    let fNotP : Nat → Nat := fun n => Nat.nth positiveNotP (n - 1)
    let countNotP : Nat → Nat := fun x => Set.ncard {m : Nat | 0 < m ∧ m ≤ x ∧ ¬ P m}
    Set.Infinite positiveP →
    Set.Infinite positiveNotP →
    ∀ k : Nat, 1 ≤ k →
      Filter.Tendsto
        (fun m : Nat => (fNotP m : Real) / (m : Real) ^ (1 + 1 / (k : Real)))
        Filter.atTop Filter.atTop →
      ∀ n : Nat, 1 ≤ n →
        Nat.rec (motive := fun _ => Nat) n (fun _ x => n + countNotP x) (k + 1) = fP n

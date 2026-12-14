import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n : ℕ, 6 < n →
      ∃ w : Fin n → Fin (n + 19) → ℝ,
        (∀ i g, 0 < w i g) ∧
        let value := fun (i : Fin n) (S : Finset (Fin (n + 19))) => S.sum (w i)
        let bundle := fun (A : Fin (n + 19) → Fin n) (i : Fin n) =>
          Finset.univ.filter (fun g => A g = i)
        let benchmark := fun (i : Fin n) (S : Finset (Fin (n + 19))) =>
          ⨆ T : {T : Finset (Fin (n + 19)) // T ⊆ S},
            min (value i T.val) (value i (S \ T.val))
        let score := fun (A : Fin (n + 19) → Fin n) =>
          ⨅ i : Fin n, ⨅ j : Fin n,
            let share := benchmark i (bundle A i ∪ bundle A j)
            if i = j ∨ share = 0 then (1 : ℝ)
            else min 1 (value i (bundle A i) / share)
        (⨆ A : Fin (n + 19) → Fin n, score A) ≤ (Real.sqrt 79 - 5) / 4

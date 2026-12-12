import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n : ℕ, 2 ≤ n → ∀ G : SimpleGraph (Fin n), G.Connected →
      ∀ s : ℝ, 0 ≤ s → s < 1 → ∀ θ : Fin n → Fin n → ℝ,
        (∀ p q : Fin n, p < q → G.Adj p q → 0 ≤ θ p q ∧ θ p q < 2 * Real.pi) →
        let localTerm : Fin n → Fin n → ℂ → Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
          fun p q z y x =>
            if ∀ k : Fin n, k ≠ p → k ≠ q → y k = x k then
              (if x p = 0 ∧ x q = 0 ∧ y p = 0 ∧ y q = 0 then 1 else 0) +
              (if x p = 0 ∧ x q = 0 ∧ y p = 1 ∧ y q = 1 then z else 0) +
              (if x p = 1 ∧ x q = 1 ∧ y p = 0 ∧ y q = 0 then (starRingEnd ℂ) z else 0) +
              (if x p = 1 ∧ x q = 1 ∧ y p = 1 ∧ y q = 1 then
                (Complex.normSq z : ℂ) else 0)
            else 0
        let H : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
          -(Finset.sum Finset.univ fun p : Fin n =>
            Finset.sum Finset.univ fun q : Fin n =>
              if p < q ∧ G.Adj p q then
                localTerm p q ((s : ℂ) * Complex.exp ((θ p q : ℂ) * Complex.I))
              else 0)
        ∃ hH : H.IsHermitian,
          let eigenvalues : List ℝ := (Finset.univ.val.map hH.eigenvalues).sort (· ≤ ·)
          let gap := eigenvalues.getD 1 0 - eigenvalues.getD 0 0
          1 - s ^ 2 ≤ gap ∧
            (3 ≤ n →
              (∃ c : Fin n, ∀ p q : Fin n,
                G.Adj p q ↔ (p = c ∧ q ≠ c) ∨ (q = c ∧ p ≠ c)) →
              gap = 1 - s ^ 2)

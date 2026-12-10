import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let binaryString {k : ℕ} (s t : Fin k → ℕ) : List Bool :=
    (List.ofFn fun i : Fin k => List.replicate (s i) false ++ List.replicate (t i) true).flatten
  let chainGraph (b : List Bool) : SimpleGraph (Fin b.length) := {
    Adj := fun i j =>
      (i < j ∧ b.get i = false ∧ b.get j = true) ∨
      (j < i ∧ b.get j = false ∧ b.get i = true)
    symm := ⟨fun _ _ h => h.elim Or.inr Or.inl⟩
    loopless := ⟨fun i h => h.elim (fun h => (lt_irrefl i) h.1) (fun h => (lt_irrefl i) h.1)⟩
  }
  let seidel {n : ℕ} (G : SimpleGraph (Fin n)) : Matrix (Fin n) (Fin n) ℝ := by
    classical
    exact Matrix.of (fun _ _ => 1) - 1 - (2 : ℝ) • G.adjMatrix ℝ
  let energy {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
    (M.charpoly.roots.map (fun x => |x|)).sum
  let Gamma (n k : ℕ) (b : List Bool) : Prop :=
    ∃ s₁ tₖ : ℕ, 1 ≤ s₁ ∧ s₁ ≤ n - 2 * k + 1 ∧ 1 ≤ tₖ ∧ tₖ ≤ n - 2 * k + 1 ∧
      s₁ + tₖ = n - 2 * k + 2 ∧
      b = List.replicate s₁ false ++ (List.replicate (k - 1) [true, false]).flatten ++
        List.replicate tₖ true
  ∀ n k : ℕ, 1 ≤ k → 2 * k ≤ n → ∀ s t : Fin k → ℕ,
    (∀ i : Fin k, 1 ≤ s i) → (∀ i : Fin k, 1 ≤ t i) →
    (∑ i : Fin k, (s i + t i)) = n → ∀ h : List Bool, Gamma n k h →
    energy (seidel (chainGraph h)) ≤ energy (seidel (chainGraph (binaryString s t))) ∧
    (energy (seidel (chainGraph (binaryString s t))) = energy (seidel (chainGraph h)) ↔
      Gamma n k (binaryString s t))

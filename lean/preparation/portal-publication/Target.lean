import Mathlib

/-- Integer accumulators after reading successive parts. -/
def A344611.sumsFrom (z : ℤ) : List ℕ → List ℤ
  | [] => []
  | a :: q => ((a : ℤ) - z) :: A344611.sumsFrom ((a : ℤ) - z) q

/-- The reverse-alternating sum of the parts in weakly decreasing order. -/
noncomputable def A344611.reverseAlternatingSum {m : ℕ} (p : Nat.Partition m) : ℤ :=
  (A344611.sumsFrom 0 (p.parts.sort (· ≥ ·))).getLastD 0

/-- The number of partitions of twice the index with nonnegative sum in this sense. -/
noncomputable def A344611.nonnegativeCount (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition (2 * n) // 0 ≤ A344611.reverseAlternatingSum p}

/-- The number of partitions of twice the index plus one into an odd number of parts. -/
noncomputable def A344611.oddLengthCount (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition (2 * n + 1) // Odd p.parts.card}

/-- Wiseman's comparison at every natural index, including zero. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, A344611.nonnegativeCount n ≤ A344611.oddLengthCount n

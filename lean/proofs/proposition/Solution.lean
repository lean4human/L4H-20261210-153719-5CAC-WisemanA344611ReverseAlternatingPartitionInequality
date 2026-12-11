-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Words.Compositions.WisemanA344611OddLengthInjection

open D5.S1.Words.Compositions

private theorem a344611_sumsFrom_eq (parts : List ℕ) (z : ℤ) :
    A344611.sumsFrom z parts = TrimmedAlternatingPartitions.sumsFrom z parts := by
  induction parts generalizing z with
  | nil => rfl
  | cons a parts ih =>
    simp only [A344611.sumsFrom, TrimmedAlternatingPartitions.sumsFrom, ih]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, A344611.nonnegativeCount, A344611.oddLengthCount,
    A344611.reverseAlternatingSum, a344611_sumsFrom_eq,
    WisemanA344611OddLengthInjection.claim, WisemanA344611OddLengthInjection.a344611,
    WisemanA344611OddLengthInjection.a160786,
    WisemanA344611OddLengthInjection.reverseAlternatingSum,
    TrimmedAlternatingPartitions.trimmedSums] using WisemanA344611OddLengthInjection.result

import Mathlib

private def erdos838GeneralPosition (P : Finset (ℝ × ℝ)) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
    p ≠ q → p ≠ r → q ≠ r → ¬ Collinear ℝ ({p, q, r} : Set (ℝ × ℝ))

private noncomputable def erdos838ConvexSubsetCount (P : Finset (ℝ × ℝ)) : ℕ := by
  classical
  exact (P.powerset.filter fun S =>
    ∀ p ∈ S, p ∉ convexHull ℝ (↑(S.erase p) : Set (ℝ × ℝ))).card

private noncomputable def erdos838MinimumCount (n : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ P : Finset (ℝ × ℝ),
    P.card = n ∧ erdos838GeneralPosition P ∧ erdos838ConvexSubsetCount P = m}

def wishpool_target_prop : Prop :=
  ∃ c : ℝ,
    Filter.Tendsto
      (fun n : ℕ => Real.log (erdos838MinimumCount n : ℝ) / (Real.log (n : ℝ)) ^ 2)
      Filter.atTop (nhds c)

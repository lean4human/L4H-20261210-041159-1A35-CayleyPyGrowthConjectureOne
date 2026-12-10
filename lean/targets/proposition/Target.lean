import Mathlib

def CayleyPyGrowthConjectureOne.transpositions (n : ℕ) : Set (Equiv.Perm (Fin n)) :=
  {g | g.IsSwap}

/-- At most three transpositions, including the empty product. -/
def CayleyPyGrowthConjectureOne.tripleProducts (n : ℕ) : Set (Equiv.Perm (Fin n)) :=
  {g | ∃ l : List (Equiv.Perm (Fin n)),
    l.length ≤ 3 ∧ (∀ t ∈ l, t.IsSwap) ∧ l.prod = g}

def CayleyPyGrowthConjectureOne.generators (n : ℕ) : Set (Equiv.Perm (Fin n)) :=
  if IsSquare n then CayleyPyGrowthConjectureOne.tripleProducts n
  else CayleyPyGrowthConjectureOne.transpositions n

noncomputable def CayleyPyGrowthConjectureOne.diameter (n : ℕ) : ℚ :=
  (SimpleGraph.mulCayley (CayleyPyGrowthConjectureOne.generators n)).diam

/-- The degree-two bound for the diameter constituents of this generator family. -/
def wishpool_target_prop : Prop :=
  ∃ p : ℕ, 0 < p ∧ ∃ P : ℕ → Polynomial ℚ, ∃ N : ℕ,
    (∀ i : ℕ, i < p → (P i).natDegree ≤ 2) ∧
    ∀ n : ℕ, N ≤ n →
      CayleyPyGrowthConjectureOne.diameter n = (P (n % p)).eval (n : ℚ)

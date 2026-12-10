import Mathlib

open scoped BigOperators

/-- A Boolean setting string with an even number of Y measurements. -/
abbrev AlaiGhzMermin.Setting (n : ℕ) :=
  {x : Fin n → Bool // hammingDist x (fun _ => false) % 2 = 0}

/-- A predetermined pair of X and Y outcomes for every party. -/
abbrev AlaiGhzMermin.Strategy (n : ℕ) := Fin n → Bool × Bool

noncomputable def AlaiGhzMermin.boolSign (b : Bool) : ℝ := if b then -1 else 1

noncomputable def AlaiGhzMermin.target {n : ℕ} (x : AlaiGhzMermin.Setting n) : ℝ :=
  AlaiGhzMermin.boolSign (decide ((hammingDist x.1 (fun _ => false) / 2) % 2 = 1))

def AlaiGhzMermin.responseBit {n : ℕ} (lambda : AlaiGhzMermin.Strategy n)
    (x : AlaiGhzMermin.Setting n) (i : Fin n) : Bool :=
  if x.1 i then (lambda i).2 else (lambda i).1

noncomputable def AlaiGhzMermin.response {n : ℕ} (lambda : AlaiGhzMermin.Strategy n)
    (x : AlaiGhzMermin.Setting n) (I : Finset (Fin n)) : ℝ :=
  ∏ i ∈ I, AlaiGhzMermin.boolSign (AlaiGhzMermin.responseBit lambda x i)

def AlaiGhzMermin.IsDensity {n : ℕ}
    (rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ) : Prop :=
  (∀ x lambda, 0 ≤ rho x lambda) ∧ (∀ x, ∑ lambda, rho x lambda = 1)

noncomputable def AlaiGhzMermin.correlator {n : ℕ}
    (rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ)
    (x : AlaiGhzMermin.Setting n) (I : Finset (Fin n)) : ℝ :=
  ∑ lambda, rho x lambda * AlaiGhzMermin.response lambda x I

/-- Full correlations match the GHZ signs and every nonempty proper marginal has zero correlation. -/
def AlaiGhzMermin.Faithful {n : ℕ}
    (rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ) : Prop :=
  AlaiGhzMermin.IsDensity rho ∧
  (∀ x, AlaiGhzMermin.correlator rho x Finset.univ = AlaiGhzMermin.target x) ∧
  (∀ x I, I.Nonempty → I ≠ Finset.univ → AlaiGhzMermin.correlator rho x I = 0)

/-- The largest pairwise L1 distance over the finite set of measurement settings. -/
noncomputable def AlaiGhzMermin.M {n : ℕ}
    (rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ) : ℝ :=
  sSup (Set.range fun xy : AlaiGhzMermin.Setting n × AlaiGhzMermin.Setting n =>
    ∑ lambda, |rho xy.1 lambda - rho xy.2 lambda|)

noncomputable def AlaiGhzMermin.F {n : ℕ}
    (rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ) : ℝ :=
  AlaiGhzMermin.M rho / 2

def AlaiGhzMermin.ratio (n : ℕ) : ℕ := 2 ^ ((n - 1) / 2)

noncomputable def AlaiGhzMermin.classicalS (n : ℕ) : ℝ :=
  ((AlaiGhzMermin.ratio n : ℝ) + 1) / (2 * (AlaiGhzMermin.ratio n : ℝ))

def AlaiGhzMermin.attainableF (n : ℕ) : Set ℝ :=
  {z | ∃ rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ,
    AlaiGhzMermin.Faithful rho ∧ AlaiGhzMermin.F rho = z}

noncomputable def AlaiGhzMermin.Fmin (n : ℕ) : ℝ := sInf (AlaiGhzMermin.attainableF n)

/-- Alai, arXiv:2608.00124v1, Conjecture 1, equation (5) on PDF page 4. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    AlaiGhzMermin.Fmin n = (AlaiGhzMermin.ratio n : ℝ) / (2 * ((AlaiGhzMermin.ratio n : ℝ) + 1)) ∧
    AlaiGhzMermin.Fmin n = 1 / (4 * AlaiGhzMermin.classicalS n) ∧
    AlaiGhzMermin.Fmin n * AlaiGhzMermin.classicalS n = 1 / 4 ∧
    (∃ rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ,
      AlaiGhzMermin.Faithful rho ∧ AlaiGhzMermin.F rho = AlaiGhzMermin.Fmin n) ∧
    (∀ rho : AlaiGhzMermin.Setting n → AlaiGhzMermin.Strategy n → ℝ,
      AlaiGhzMermin.Faithful rho → AlaiGhzMermin.Fmin n ≤ AlaiGhzMermin.F rho)

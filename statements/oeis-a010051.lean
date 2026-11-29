import Mathlib

/-!
# A010051: Fourier symmetry of the prime indicator

Source: https://oeis.org/A010051, Andres Cicuttin, Aug 23 2020.
The magnitude convention follows the linked A289777 spectrum and its Mathematica code.

We read the growth of symmetry as uniform convergence of the additive difference
of reflected magnitudes to zero. For even `n`, zero-based bins `k` and `n / 2 - k`
are reflected around `n / 4`, which is position `1 + n / 4` in one-based indexing.
Both bins are in the positive half-spectrum. Exponents that start at `j` instead
of `j - 1` change the Fourier coefficient by a unit phase and preserve its magnitude.
-/

namespace OMA.S_oeis_a010051

/-- The prime indicator polynomial for the first `n` terms of A010051. -/
noncomputable def primeSum (n : ℕ) (z : ℂ) : ℂ :=
  ∑ j ∈ Finset.Icc 1 n, if j.Prime then z ^ j else 0

/-- The unit complex number for the zero-based Fourier frequency `k`. -/
noncomputable def frequency (n k : ℕ) : ℂ :=
  Complex.exp (((2 * Real.pi * (k : ℝ) / (n : ℝ) : ℝ) : ℂ) * Complex.I)

/-- The magnitude of the unitary discrete Fourier transform. -/
noncomputable def magnitude (n k : ℕ) : ℝ :=
  ‖primeSum n (frequency n k)‖ / Real.sqrt (n : ℝ)

theorem main : ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → Even n →
    ∀ k : ℕ, 0 < k → k < n / 2 →
      |magnitude n k - magnitude n (n / 2 - k)| < ε := by
  sorry

end OMA.S_oeis_a010051

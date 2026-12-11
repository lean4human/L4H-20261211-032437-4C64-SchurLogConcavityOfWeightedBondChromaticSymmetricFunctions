import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (d : ℕ), 1 ≤ d →
    let r := 2 * d
    let WeightedBlock := Finset (Fin n) × (Fin r → Fin (n + 1))
    let WeightedPartition := Finset WeightedBlock
    let valid := fun (p : WeightedPartition) =>
      (∀ a ∈ p, a.1.Nonempty ∧ (G.induce (↑(a.1) : Set (Fin n))).Connected ∧
        (∑ i : Fin r, (a.2 i).val) = a.1.card - 1) ∧
      (∀ v : Fin n, ∃! a : WeightedBlock, a ∈ p ∧ v ∈ a.1)
    let partitions := (Finset.univ : Finset WeightedBlock).powerset.filter valid
    let bottom : WeightedPartition :=
      (Finset.univ : Finset (Fin n)).image
        (fun v => ({v}, fun _ : Fin r => (⟨0, Nat.zero_lt_succ n⟩ : Fin (n + 1))))
    let refines := fun (p q : WeightedPartition) =>
      (∀ a ∈ p, ∃ b ∈ q, a.1 ⊆ b.1) ∧
      (∀ b ∈ q, ∀ i : Fin r,
        (∑ a ∈ p.filter (fun a => a.1 ⊆ b.1), (a.2 i).val) ≤ (b.2 i).val)
    let mu := Nat.rec (motive := fun _ => WeightedPartition → ℤ)
      (fun _ => 0)
      (fun _ previous p =>
        if p = bottom then 1
        else -(∑ q ∈ partitions.filter (fun q => q ≠ p ∧ refines q p), previous q))
      (n + 1)
    let monomial := fun (exponent : Fin r → ℕ) =>
      ∏ i : Fin r, (MvPolynomial.X i : MvPolynomial (Fin r) ℤ) ^ exponent i
    let component := fun (k : ℕ) =>
      ∑ p ∈ partitions.filter (fun p => n - p.card = k),
        mu p • monomial (fun i => ∑ a ∈ p, (a.2 i).val)
    let completeHomogeneous := fun (k : ℤ) =>
      ∑ e ∈ (Finset.univ : Finset (Fin r → Fin (2 * r + 1))).filter
          (fun e => (∑ i : Fin r, ((e i).val : ℤ)) = k),
        monomial (fun i => (e i).val)
    let Shape := Fin r → Fin (r + 1)
    let shapes := (Finset.univ : Finset Shape).filter (fun lam =>
      Antitone (fun i : Fin r => (lam i).val) ∧ (∑ i : Fin r, (lam i).val) = r)
    let schur := fun (lam : Shape) =>
      let matrix : Matrix (Fin r) (Fin r) (MvPolynomial (Fin r) ℤ) :=
        fun i j => completeHomogeneous (((lam i).val : ℤ) - (i.val : ℤ) + (j.val : ℤ))
      Matrix.det matrix
    ∃ coefficients : Shape → ℕ,
      component d ^ 2 - component (d - 1) * component (d + 1) =
        ∑ lam ∈ shapes, coefficients lam • schur lam

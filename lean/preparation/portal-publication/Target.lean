import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      let Arc := { a : Fin n × Fin n // G.Adj a.1 a.2 }
      letI : Fintype Arc := by
        change Fintype { a : Fin n × Fin n // G.Adj a.1 a.2 }
        exact Fintype.ofFinite _
      let reverse (a : Arc) : Arc :=
        ⟨(a.val.2, a.val.1), G.symm a.property⟩
      let oriented : Finset Arc :=
        Finset.univ.filter (fun a => a.val.1 < a.val.2)
      let sourcePreserving : Finset (Equiv.Perm Arc) :=
        Finset.univ.filter (fun σ => ∀ a : Arc, (σ a).val.1 = a.val.1)
      let admissible (x : Fin n → Fin 3 → ℝ) : Prop :=
        ∀ i j : Fin n, G.Adj i j → x i ≠ x j
      let omega (u v : ℂ × ℂ) : ℂ :=
        u.1 * v.2 - u.2 * v.1
      let amplitude (x : Fin n → Fin 3 → ℝ) : ℂ :=
        let spinor (a : Arc) : ℂ × ℂ :=
          let displacement (coord : Fin 3) : ℝ := x a.val.2 coord - x a.val.1 coord
          let dx := displacement 0
          let dy := displacement 1
          let dz := displacement 2
          let length := Real.sqrt (dx ^ 2 + dy ^ 2 + dz ^ 2)
          -- Nonzero Pauli eigenvectors suffice because their scale factors cancel.
          if 0 ≤ dz then
            (Complex.ofReal (length + dz), Complex.mk dx dy)
          else
            (Complex.mk dx (-dy), Complex.ofReal (length - dz))
        (sourcePreserving.sum fun σ =>
          oriented.prod fun a => omega (spinor (σ a)) (spinor (σ (reverse a)))) /
        (oriented.prod fun a => omega (spinor a) (spinor (reverse a)))
      ∃ (maximum : ℝ) (x : Fin n → Fin 3 → ℝ),
        admissible x ∧ ‖amplitude x‖ = maximum ∧
          ∀ y : Fin n → Fin 3 → ℝ, admissible y → ‖amplitude y‖ ≤ maximum

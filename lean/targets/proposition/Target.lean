import Mathlib

def wishpool_target_prop : Prop :=
  let Vertex := Bool × ℕ × ℕ
  let aToB (a b : Vertex) : Bool :=
    ((a.2.1 == b.2.1) && (a.2.2 == b.2.2)) ||
      ((a.2.1 == b.2.1 + 1) && (a.2.2 == b.2.2)) ||
      ((a.2.1 == b.2.1) && (a.2.2 == b.2.2 + 1))
  let adjacent (u v : Vertex) : Bool :=
    if u.1 = true then (v.1 == false) && aToB v u
    else (v.1 == true) && aToB u v
  let domain (M d : ℕ) : Finset Vertex :=
    let box := (Finset.univ : Finset Bool).product ((Finset.range M).product (Finset.range M))
    box.filter (fun v =>
      let p : ℕ := if v.1 = true then 1 else 0
      v.2.1 + v.2.2 < M ∧ 2 * v.2.1 + v.2.2 + p + d < 2 * M)
  let birthCount (M d t : ℕ) : ℕ :=
    let vertices := domain M d
    let seed : Vertex := (false, 0, 0)
    let seeds := vertices.filter (fun v => v = seed)
    let step (state : Finset Vertex × Finset Vertex) : Finset Vertex × Finset Vertex :=
      let intact := vertices \ state.2
      let proposals (v : Vertex) : ℕ := (state.1.filter (fun u => adjacent u v = true)).card
      (intact.filter (fun v => proposals v = 1),
        state.2 ∪ (intact.filter (fun v => 0 < proposals v)))
    let stateAt : ℕ → Finset Vertex × Finset Vertex :=
      Nat.rec (motive := fun _ => Finset Vertex × Finset Vertex)
        (seeds, seeds) (fun _ previous => step previous)
    (stateAt t).1.card
  ∃ K : ℕ, 0 < K ∧
    ∀ b c j : ℕ, c < (2 : ℕ) ^ b → K * c < j →
      let M : ℕ := 2 ^ b
      let t : ℕ := 2 * M - (c + 1) + j
      birthCount M c t = birthCount M (c + 1) t

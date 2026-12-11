import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (H : SimpleGraph (Fin n)) (s t : Fin n),
    (H.neighborSet s).ncard ≤ (H.neighborSet t).ncard ∧
    (let inherent (induced : Bool) : Prop :=
      ∀ (m : ℕ) (G : SimpleGraph (Fin m)),
        let isCopy (f : Fin n ↪ Fin m) : Prop :=
          ∀ u v, (H.Adj u v → G.Adj (f u) (f v)) ∧
            (induced = true → G.Adj (f u) (f v) → H.Adj u v)
        (∃ f, isCopy f) →
          ∃ f, isCopy f ∧
            ∀ (x y : Fin m) (hx : x ∉ Set.range f) (hy : y ∉ Set.range f),
              x ≠ y → G.Adj x (f s) → G.Adj y (f t) →
              (induced = true →
                ¬ G.Adj x y ∧
                (∀ u, G.Adj x (f u) → u = s) ∧
                (∀ u, G.Adj y (f u) → u = t)) →
              let available : Set (Fin m) :=
                {z | z ∉ Set.range f ∧
                  (induced = true → z = x ∨ z = y ∨ ∀ u, ¬ G.Adj z (f u))}
              (G.induce available).Reachable
                ⟨x, ⟨hx, fun _ => Or.inl rfl⟩⟩
                ⟨y, ⟨hy, fun _ => Or.inr (Or.inl rfl)⟩⟩
     inherent true ∧ ¬ inherent false)

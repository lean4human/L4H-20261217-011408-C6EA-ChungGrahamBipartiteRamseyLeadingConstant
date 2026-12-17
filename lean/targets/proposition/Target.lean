import Mathlib

noncomputable def erdos558RamseyNumber (k s t : ℕ) : ℕ :=
  sInf {n : ℕ |
    ∀ coloring : SimpleGraph.TopEdgeLabeling (Fin n) (Fin k),
      ∃ color : Fin k,
        (SimpleGraph.completeBipartiteGraph (Fin s) (Fin t)).IsContained
          (coloring.labelGraph color)}

def wishpool_target_prop : Prop :=
  ∀ s t : ℕ, 2 ≤ s → s ≤ t →
    Filter.Tendsto
      (fun k : ℕ => (erdos558RamseyNumber k s t : ℝ) / (k : ℝ) ^ s)
      Filter.atTop (nhds ((t : ℝ) - 1))

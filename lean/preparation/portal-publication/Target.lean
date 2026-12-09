import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.CycleGraph

open Finset

/-- Rank zero gives score thirteen, and rank twelve gives score one. -/
private def bordaScore (ranking : Equiv.Perm (Fin 13)) (good : Fin 13) : ℕ :=
  13 - (ranking good).val

/-- The picked good outranks every good picked later for the agent taking it. -/
private def sincereDraft (word : Fin 13 → Fin 5) (profile : Fin 5 → Equiv.Perm (Fin 13))
    (pick : Equiv.Perm (Fin 13)) : Prop :=
  ∀ t u, t < u → bordaScore (profile (word t)) (pick u) <
    bordaScore (profile (word t)) (pick t)

private def draftBundle (word : Fin 13 → Fin 5) (pick : Equiv.Perm (Fin 13))
    (agent : Fin 5) : Finset (Fin 13) :=
  (univ.filter fun t => word t = agent).map pick.toEmbedding

private def bundleValue (ranking : Equiv.Perm (Fin 13)) (goods : Finset (Fin 13)) : ℕ :=
  ∑ g ∈ goods, bordaScore ranking g

/-- Both directions of each cycle edge satisfy the comparison after every deletion. -/
private def cycleEFX (word : Fin 13 → Fin 5) (profile : Fin 5 → Equiv.Perm (Fin 13))
    (pick : Equiv.Perm (Fin 13)) : Prop :=
  ∀ i j, (SimpleGraph.cycleGraph 5).Adj i j → ∀ g ∈ draftBundle word pick j,
    bundleValue (profile i) ((draftBundle word pick j).erase g) ≤
      bundleValue (profile i) (draftBundle word pick i)

/-- Anholcer et al., Problem 7.4, second question: is thirteen in the spectrum of C₅? -/
def wishpool_target_prop : Prop :=
  ∃ word : Fin 13 → Fin 5, ∀ profile : Fin 5 → Equiv.Perm (Fin 13),
    ∃ pick : Equiv.Perm (Fin 13), sincereDraft word profile pick ∧ cycleEFX word profile pick

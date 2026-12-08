/- Original license: Apache 2.0. Note: This file has been modified. -/
/-
EXCERPT, MODIFIED. Excerpts of
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos182/Foundations.lean,
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos182/Asymptotics.lean
and
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos182.lean
(Boris Alexeev's lean-proofs repository, Apache 2.0): the definitions used by the statement of
`Erdos182.erdos_182` and that statement, verbatim, with their docstrings. Changes: everything else
is left out; the proof of the theorem is replaced by `sorry`; the `module` header, the import,
this notice and the module docstring below are new.
-/

module

public import Mathlib

/-!
# Erdős Problem 182: the statement

The maximum number of edges of an `n`-vertex graph with no `k`-regular subgraph, for fixed
`k ≥ 3` (the Erdős–Sauer problem), resolved by Janzer and Sudakov.
-/

@[expose] public section

open Finset Fintype
open Filter Asymptotics Topology

namespace Erdos182

/-- `ContainsRegularSubgraph G k` means that `G` has a nonempty (not
necessarily induced or spanning) subgraph all of whose vertices have degree
exactly `k` inside that subgraph. -/
def ContainsRegularSubgraph {V : Type*} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ H : G.Subgraph, H.verts.Nonempty ∧
    ∀ v : H.verts, (H.coe.neighborSet v).ncard = k

/-- A graph is `k`-regular-subgraph-free if it has no nonempty `k`-regular
subgraph. -/
def IsRegularSubgraphFree {V : Type*} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ¬ ContainsRegularSubgraph G k

/-- The finite set of labelled `k`-regular-subgraph-free graphs on `n`
vertices. -/
noncomputable def regularSubgraphFreeGraphs (n k : ℕ) :
    Finset (SimpleGraph (Fin n)) :=
  open scoped Classical in
  Finset.univ.filter fun G ↦ IsRegularSubgraphFree G k

/-- The maximum number of edges in a graph on `n` labelled vertices which
contains no nonempty `k`-regular subgraph.

When no such graph exists the finite supremum has its standard value `0`.
For the range of Erdős Problem 182 (`k ≥ 3`) the admissible family is
nonempty; see `regularSubgraphFreeGraphs_nonempty`. -/
noncomputable def regularExtremalNumber (n k : ℕ) : ℕ :=
  open scoped Classical in
  (regularSubgraphFreeGraphs n k).sup fun G ↦ G.edgeFinset.card

/-- The natural twice-iterated logarithm of a natural number. -/
noncomputable def logLog (n : ℕ) : ℝ :=
  Real.log (Real.log (n : ℝ))

/-- **Erdős Problem 182.**  For every fixed `k ≥ 3`, the maximum number
of edges in an `n`-vertex graph with no nonempty `k`-regular subgraph is
Theta of `n log log n`. -/
theorem erdos_182 (k : ℕ) (hk : 3 ≤ k) :
    (fun n : ℕ ↦ (regularExtremalNumber n k : ℝ))
      =Θ[Filter.atTop] (fun n : ℕ ↦ (n : ℝ) * logLog n) := by
  sorry

end Erdos182

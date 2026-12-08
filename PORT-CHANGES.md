# Build changes made in the port

The files under `Solution/` are copies of Boris Alexeev's lean-proofs repository at commit
8822f7ddef30fadbd92e1c6ab4ed897af356af5e (Lean and Mathlib v4.33.0), given the `module` header and
renamed under `Solution.` (see each file's notice). To build against Mathlib v4.35.0-rc2 the lines
below were changed. None changes a statement or a definition's meaning:

- In Mathlib v4.35.0-rc2 the unprimed `Finset` product lemmas are the ordered-monoid versions; the
  ordered-semiring versions used on `ℝ` are the `₀` lemmas.
- Under the module system a public definition may not refer to a `private` one, so the few
  `private` declarations that public definitions use were made public.
- Other lines replace a renamed Mathlib lemma, or a tactic step that the newer Mathlib already
  closes, as shown.

The complete diff against the mechanical copy:

```diff
diff -r -U0 Solution/ErdosProblems/Erdos182/Chevalley.lean Solution/ErdosProblems/Erdos182/Chevalley.lean
--- Solution/ErdosProblems/Erdos182/Chevalley.lean	2026-12-08 19:30:02.116011867 +0000
+++ Solution/ErdosProblems/Erdos182/Chevalley.lean	2026-12-08 19:25:33.511361363 +0000
@@ -49 +49 @@
-private def edgeEmbedding (G : SimpleGraph V) : G.edgeFinset ↪ Sym2 V :=
+def edgeEmbedding (G : SimpleGraph V) : G.edgeFinset ↪ Sym2 V :=
diff -r -U0 Solution/ErdosProblems/Erdos182/Codegree.lean Solution/ErdosProblems/Erdos182/Codegree.lean
--- Solution/ErdosProblems/Erdos182/Codegree.lean	2026-12-08 19:30:02.119229364 +0000
+++ Solution/ErdosProblems/Erdos182/Codegree.lean	2026-12-08 19:24:50.582795484 +0000
@@ -233 +233 @@
-  apply Finset.prod_le_prod
+  apply Finset.prod_le_prod₀
diff -r -U0 Solution/ErdosProblems/Erdos182/KeyConditional.lean Solution/ErdosProblems/Erdos182/KeyConditional.lean
--- Solution/ErdosProblems/Erdos182/KeyConditional.lean	2026-12-08 19:30:02.122675498 +0000
+++ Solution/ErdosProblems/Erdos182/KeyConditional.lean	2026-12-08 19:24:50.583156140 +0000
@@ -222 +222 @@
-  exact Finset.prod_le_one (fun x _ ↦ (hp x).1) (fun x _ ↦ (hp x).2)
+  exact Finset.prod_le_one₀ (fun x _ ↦ (hp x).1) (fun x _ ↦ (hp x).2)
diff -r -U0 Solution/ErdosProblems/Erdos182/PRSFactor.lean Solution/ErdosProblems/Erdos182/PRSFactor.lean
--- Solution/ErdosProblems/Erdos182/PRSFactor.lean	2026-12-08 19:30:02.112718056 +0000
+++ Solution/ErdosProblems/Erdos182/PRSFactor.lean	2026-12-08 19:26:03.678815247 +0000
@@ -386 +386 @@
-    Equiv.setCongr (SimpleGraph.neighborSet_map K f v).symm
+    Set.equivOfEq (SimpleGraph.neighborSet_map K f v).symm
```

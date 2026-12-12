# Erdős Problem 182: graphs with no k-regular subgraph have Θ(n log log n) edges

**Label: unconditional classical formalization (port) — not novel mathematics,
not statement-only, not conditional, not a reduction.**

For fixed k >= 3, the Erdős–Sauer problem asks for the maximum number of edges of an n-vertex graph with no nonempty k-regular subgraph. Janzer and Sudakov proved that it is Θ(n log log n). This project contains a Lean proof of that result. The Lean proof is Boris Alexeev's formalisation from his lean-proofs repository, ported without mathematical change to a current Lean and Mathlib.

## Scope

Formalized: for every k >= 3, the maximum number of edges of an n-vertex graph with no nonempty k-regular subgraph is Θ(n log log n) as n → ∞, as Erdos182.erdos_182. The Solution also proves the n^(1+o(1)) corollaries, which are not registered here.

The registered theorem is `Erdos182.erdos_182` (see `comparator.json`).
`Challenge.lean` is the statement and its definitions verbatim from Boris
Alexeev's [plby/lean-proofs](https://github.com/plby/lean-proofs) formalisation
at commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`, with the proof replaced
by `sorry` as the Palomar comparator layout requires; `Solution/` is the port
of that proof to Lean/Mathlib `v4.35.0-rc2`, with every build change listed in
`PORT-CHANGES.md`. No statement and no definition was changed in the port.

Note: `google-deepmind/formal-conjectures` has no
`FormalConjectures/ErdosProblems/182.lean` file (checked against upstream
`main`, December 2026), so there is no formal-conjectures statement to
byte-match; the statement here is Alexeev's, for
[Erdős Problem 182](https://www.erdosproblems.com/182).

Attribution and provenance are recorded in `formalization.yaml`: the Lean
proof is Boris Alexeev's (AI-generated, as recorded there), the underlying
mathematics is the cited literature result, and this repository is only the
port and packaging. License: Apache-2.0 (see `LICENSE`).

## Verify

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build Solution
```

CI (`.github/workflows/ci.yml`) builds `Solution` and audits
`#print axioms Erdos182.erdos_182`, requiring only the standard axioms
`propext`, `Classical.choice`, `Quot.sound` and no `sorry`.

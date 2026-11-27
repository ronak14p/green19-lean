# Green19: popular corners in F_2^n x F_2^n, exponent C = 4 (Lean 4)

A Lean 4 / Mathlib formalization that the exponent in Ben Green's Open Problem 19 is exactly 4.

Submission to the Palomar registry: <https://submit.palomar-registry.org/>.
Licence: Apache-2.0 (see `LICENSE`).

## The compared theorem

`Challenge.lean` states `Green19.green_19 : C = 4`; `Solution.lean` proves it. Comparator checks that
the two declarations have the same type (and that the four definitions they depend on agree) and that
the proof uses only `propext`, `Quot.sound` and `Classical.choice`.

In words. Call a real exponent `c` *valid* if there is an absolute constant `K > 0` such that for every
density `0 < alpha < 1` and every sufficiently large `n` (depending on `alpha`), every set
`A` of at least `alpha * N^2` points of `F_2^n x F_2^n`, `N = 2^n`, contains a nonzero difference `d` for
which the number of corners `(x, y), (x + d, y), (x, y + d)` inside `A` is at least `K * alpha^c * N^2`.
`C` is the infimum of the valid exponents (`ValidExponent`, `C` in `Challenge.lean`). The theorem says
`C = 4`. The proof establishes the exact characterization `ValidExponent c <-> 4 <= c`
(`Green19.validExponent_iff`), from which `green_19`, `green_19.lower` (`3.13 <= C`) and
`green_19.upper` (`C <= 4`) follow.

The four definitions (`IsCorner`, `S`, `ValidExponent`, `C`) and the statement are copied verbatim
from `FormalConjectures/GreensOpenProblems/19.lean` in `google-deepmind/formal-conjectures`
(commit `f606af160664c5a10952e9a957b100a1cd45bbeb`; the file is identical to the one at
`9097e2f90e66d2f6244209cb1c07f7120d17ec53`). The only additions are the local abbreviations `𝔽` and
`𝔽₂` (copied from `FormalConjecturesForMathlib/Data/ZMod/Fp.lean`), because a Palomar Challenge may
import only Lean core and Mathlib.

## Proof architecture (the Lean proof that is present)

All in `Solution.lean` (one module, namespace `Green19`, about 6,990 lines):

1. **Finite weighted triforce inequality** (`weightedTriforce_ge_div_256`, then tensor squaring to
   `weightedTriforce_ge_pow_four`: `T(f) >= mu(f)^4`) on finite product probability spaces.
2. **Upper bound, `ValidExponent 4`**: Mandache's two-energy Walsh-Fourier regularity lemma on `F_2^n`
   (boxings, `Cond1`, `Cond2`), three-partite linear slicing and triangle counting, ending in
   `popular_corner_f2_pow_four`, `validExponent_four`, `validExponent_of_ge_four`.
3. **Lower bound, no `c < 4` is valid**: Mandache's explicit `2 x 2 x 2` kernel (density 13/32),
   Behrend's constructive 3-AP-free sphere set (`behrend_ap3_free`), the Fox-Sah-Sawhney-Stoner-Zhao
   tripartite triforce hypergraph identity (`ruzsa_szemeredi_triforce_density`), and a transversal
   Hoeffding concentration argument on `F_2^n x F_2^n` (`mandache_random_corner_upper`), giving
   `not_validExponent_of_lt_four`.

## Scope and limitations

- Formalized: the exact characterization of valid exponents and `C = 4`.
- Not formalized: the omega(delta^4) statement of Fox-Sah-Sawhney-Stoner-Zhao (needs the triangle
  removal lemma and is not needed for `C = 4`), and the corresponding question for squares (open).
- The statement follows the formal-conjectures reading: `K` is chosen before `alpha`; "`n` large" may
  depend on `alpha`; `d` must be nonzero. Green's text writes `A subset F_2^n` (a slip for `F_2^n x F_2^n`)
  and omits `d != 0`.
- No novelty is claimed. The mathematics is due to Mandache (arXiv:1804.03972) and to Fox, Sah, Sawhney,
  Stoner and Zhao (arXiv:1903.04863); this repository is a machine-checked formalization of it.

## Production and review

The Lean proof was produced by an AI agent pipeline (no human wrote the proof) as a Lean 4.33.1 file
(`Green19.green_19.standalone.lean`, SHA-256 `4032046c1b6f4916311301822d867c44b2a6848f705be94ed26214b03733036d`),
audited by independent AI reviewers, and then ported to the module system (on Lean `v4.35.0-rc2`, then pinned to final `v4.35.0`) by an AI
worker. No human has read the Lean source line by line. The port changes only: the module header, one
`attribute [-instance]` line (a Mathlib instance-resolution change for `ZMod 2`, documented in the file),
and two proof lines. See `PORT.diff` against the 4.33.1 file. Details are in `formalization.yaml`.

## Check it yourself

```bash
# toolchain: leanprover/lean4:v4.35.0 (see lean-toolchain), Mathlib v4.35.0 (see lake-manifest.json)
lake exe cache get
lake build                       # builds Challenge (one intentional sorry) and Solution
bash scripts/verify-comparator.sh   # Palomar's lake comparator: Lean kernel, NanoDa, con-ron (needs bwrap)
python3 scripts/check-lean-sources.py   # module header and 10,000-line cap
ruby scripts/validate-formalization.rb formalization.yaml
```

`Solution.lean` ends with `#print axioms` for every main theorem; each reports
`[propext, Classical.choice, Quot.sound]`.

The scripts under `scripts/` are copied from the Palomar template
(<https://github.com/PalomarRegistry/PalomarTemplate>, Apache-2.0).

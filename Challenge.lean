/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Ronak Patel / Avon Labs.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

@[expose] public section

/-!
# Ben Green's Open Problem 19: popular corners in `𝔽₂ n × 𝔽₂ n`

`C` is the infimum of the exponents `c` for which the following holds, uniformly for `0 < α < 1`:
every set `A ⊆ 𝔽₂ n × 𝔽₂ n` of density at least `α`, for `n` large enough (depending on `α`),
has a nonzero difference `d` such that the number of corners `(x, y), (x + d, y), (x, y + d)`
in `A` is at least `K * α ^ c * N ^ 2`, where `N = 2 ^ n` and `K > 0` is an absolute constant.

The statement `green_19 : C = 4` is the statement of `Green19.green_19` in
`google-deepmind/formal-conjectures` (`FormalConjectures/GreensOpenProblems/19.lean`,
commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`); the definitions below are copied from that file;
`𝔽` and `𝔽₂` are local copies of the notation of `FormalConjecturesForMathlib/Data/ZMod/Fp.lean`
(equal to it by `rfl`), because Palomar Challenge files cannot import `formal-conjectures`.

The mathematical content is due to Mandache (`arXiv:1804.03972`, `3.13 ≤ C ≤ 4`) and to Fox, Sah,
Sawhney, Stoner and Zhao (`arXiv:1903.04863`, `C = 4`). The Solution is a Lean formalization
of that argument.

*References:*
- [Gr26] Ben Green, *100 open problems*, Problem 19.
- [FSS20] Fox, Sah, Sawhney, Stoner, Zhao, *Triforce and corners*, Math. Proc. Cambridge Philos. Soc. 169 (2020).
- [Ma21] Mandache, *A variant of the corners theorem*, Math. Proc. Cambridge Philos. Soc. 171 (2021).
-/


open Finset Real
open scoped BigOperators

abbrev 𝔽 (p n : ℕ) := Fin n → ZMod p
abbrev 𝔽₂ (n : ℕ) := 𝔽 2 n

namespace Green19

section GroupDefs
variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

/-- A corner in $A$ with common difference $d$. -/
def IsCorner (A : Finset (G × G)) (x y d : G) : Prop :=
  (x, y) ∈ A ∧ (x + d, y) ∈ A ∧ (x, y + d) ∈ A

/-- Set of corners of size $d$ in $A$. -/
noncomputable def S (d : G) (A : Finset (G × G)) : Finset (G × G) :=
  open scoped Classical in
  univ.filter (fun p => IsCorner A p.1 p.2 d)

end GroupDefs

/-- True if the given exponent satisfies Green's conditions. -/
def ValidExponent (c : ℝ) : Prop :=
  ∃ K > 0,
    ∀ α, 0 < α → α < 1 →
      ∀ᶠ n in Filter.atTop,
        ∀ A : Finset (𝔽₂ n × 𝔽₂ n),
          let N : ℝ := (Fintype.card (𝔽₂ n) : ℝ)
          (A.card : ℝ) ≥ α * N^2 →
          ∃ d : 𝔽₂ n, d ≠ 0 ∧ ((S d A).card : ℝ) ≥ K * α^c * N^2

/-- The infimum of all valid exponents. -/
noncomputable def C : ℝ := sInf {c | ValidExponent c}

/--
What is $C$, the infimum of all exponents $c$ for which the following is true, uniformly for
$0 < \alpha < 1$? Suppose that $A \subset \mathbb{F}_2^n \times \mathbb{F}_2^n$ is a set of density
$\alpha$. Write $N := 2^n$. Then there is some $d \neq 0$ such that $A$ contains $\gg \alpha^c N^2$
corners $(x,y), (x,y+d), (x+d,y)$. This is resolved by [FSS20]: $C = 4$.
-/
theorem green_19 : C = 4 := by
  sorry

end Green19

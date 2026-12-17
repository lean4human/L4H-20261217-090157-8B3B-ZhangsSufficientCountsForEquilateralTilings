import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

The geometry predicates reuse the E634 double-angle-count target and adapt
Erdos634.Triangle.IsCongruentTriangleTileable and its helper definitions from
Formal Conjectures, FormalConjectures/ErdosProblems/634.lean at commit
9bc65daced6ad17f08f3fada894af359ce75c38b.
This adaptation specifies the outer triangle's side lengths and the common
tile's side lengths as multisets.
-/

private abbrev E634Triangle := Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))

private noncomputable def E634SideLengths (triangle : E634Triangle) : Multiset ℝ :=
  {dist (triangle.points 0) (triangle.points 1),
   dist (triangle.points 1) (triangle.points 2),
   dist (triangle.points 2) (triangle.points 0)}

private def E634HasSides (triangle : E634Triangle) (a b c : ℕ) : Prop :=
  E634SideLengths triangle = ({(a : ℝ), (b : ℝ), (c : ℝ)} : Multiset ℝ)

private def E634IsTilingBy (outer : E634Triangle) (tiles : Finset E634Triangle)
    (a b c : ℕ) : Prop :=
  (∀ tile ∈ tiles, E634HasSides tile a b c) ∧
  (∀ first ∈ tiles, ∀ second ∈ tiles,
    first ≠ second → first.interior ∩ second.interior = ∅) ∧
  (⋃ tile ∈ tiles, tile.closedInterior) = outer.closedInterior

private def E634HasTilingWithCount (x y z a b c count : ℕ) : Prop :=
  ∃ (outer : E634Triangle) (tiles : Finset E634Triangle),
    E634HasSides outer x y z ∧ E634IsTilingBy outer tiles a b c ∧ tiles.card = count

/-- Yan X Zhang's Theorem 4, arXiv:2512.22696v4, Section 3.1, page 5. -/
def wishpool_target_prop : Prop :=
  ∀ a b c : ℕ,
    0 < a → 0 < b → 0 < c →
    Nat.Coprime a b → Nat.Coprime a c → Nat.Coprime b c →
    c ^ 2 = a ^ 2 + b ^ 2 + a * b →
    let threshold : ℤ :=
      3 * Int.ceil (((c : ℝ) ^ 2 - (a : ℝ) - (b : ℝ)) / ((a : ℝ) * (b : ℝ)))
    ∀ m : ℤ, threshold ≤ m →
      let multiplier := m.toNat
      let side := multiplier * a * b
      E634HasTilingWithCount side side side a b c (multiplier ^ 2 * a * b)

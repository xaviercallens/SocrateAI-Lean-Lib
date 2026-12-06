/-
Copyright (c) 2026 SocrateAI Contributors. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: SocrateAI Team

## Scientific References

- [Sreejith2016] Sreejith, R. P.; Mohanraj, K.; Jost, J.; Saucan, E.; Samal, A.
  *Forman curvature for complex networks*.
  Journal of Statistical Mechanics: Theory and Experiment 2016(6), 063206.
  DOI: 10.1088/1742-5468/2016/06/063206

- [Samal2018] Samal, A.; Sreejith, R. P.; Gu, J.; Liu, S.; Saucan, E.; Jost, J.
  *Comparative analysis of two discretizations of Ricci curvature for complex networks*.
  Scientific Reports 8, 8650 (2018). DOI: 10.1038/s41598-018-27001-3

- [Saucan2019] Saucan, E.; Sreejith, R. P.; Vivek-Ananth, R. P.; Jost, J.; Samal, A.
  *Discrete Ricci curvatures for directed networks*.
  Chaos, Solitons & Fractals 118, 347-360 (2019). DOI: 10.1016/j.chaos.2018.11.031

- [Botnan2022] Botnan, M. B.; Oppermann, S.; Oudot, S.
  *Signed barcodes for multi-parameter persistence via rank decompositions and stability of signed matchings*.
  SoCG 2022 / arXiv:2107.06800.

- [Polchinski1998] Polchinski, J.
  *String Theory, Volume I*. Cambridge University Press, 1998.
  DOI: 10.1017/CBO9780511816079
-/

import SocrateAI.Core.Algebra
import SocrateAI.Duality.DualScale
import SocrateAI.Duality.EffectiveScale

/-!
# Discrete Ricci Algebra, Planar Degree Defects, 2D Mobius Inversion, and Dual-Scale Biological Hierarchy

Pure Lean 4 core (`Int` / `List`, zero external library imports) formalization
for the `SocrateAI.Biology` domain, bridging `SocrateAI-Lean-Lib` with
`SocrateAI-Scientific-OrganonBiosymbolicum`.

## Scope Statement
Every declaration in this module proves an exact integer-arithmetic or
finite-list algebraic invariant:
1. Integer augmented 2-complex Forman-Ricci curvature `4 - du - dv + 3 * tri`
   and directed Forman curvature `2 - inDeg - outDeg`.
2. Planar degree-6 defect balance `6 - d` and disclination dipole cancellation
   over finite integer degree lists.
3. Exact 2D grid Mobius inclusion-exclusion cell reconstruction and tiling
   identities over `Int`.
4. Multiscale biological length hierarchy `lMol <= lCell <= lNiche <= lOrgan`
   and dual-scale reciprocity `lMicro * lMacro = lStar * lStar`, explicitly
   bridging `SocrateAI.Duality.DualScale` and `SocrateAI.Duality.EffectiveScale`.
5. Non-negativity and exact zero characterization for two-component integer
   quadratic energy `grad^2 + curl^2` and finite integer-list square sums.

No continuum manifold, real-valued spectrum, or empirical clinical claim is
asserted in this formalization.
-/

namespace SocrateAI.Biology.DiscreteRicciAndDualScale

open SocrateAI.Core.Algebra
open SocrateAI.Duality.DualScale
open SocrateAI.Duality.EffectiveScale

/-! ## 1. Integer Augmented & Directed Forman-Ricci Curvature -/

/-- Unweighted 2-complex augmented Forman-Ricci curvature of an edge `(u, v)`
    with endpoint degrees `du`, `dv` and incident triangle count `tri`:
    `F_2(u, v) = 4 - du - dv + 3 * tri`. -/
def augmentedForman (du dv tri : Int) : Int :=
  4 - du - dv + 3 * tri

/-- An edge has strictly negative augmented Forman curvature if and only if
    its degree sum strictly exceeds `4 + 3 * tri`. -/
theorem augmentedForman_neg_iff (du dv tri : Int) :
    augmentedForman du dv tri < 0 ↔ du + dv > 4 + 3 * tri := by
  dsimp [augmentedForman]
  omega

/-- Adding triangles shifts augmented Forman curvature by exactly `3 * (t2 - t1)`. -/
theorem augmentedForman_triangle_shift (du dv t1 t2 : Int) :
    augmentedForman du dv t2 - augmentedForman du dv t1 = 3 * (t2 - t1) := by
  dsimp [augmentedForman]
  omega

/-- Monotonicity of augmented Forman curvature in the incident triangle count. -/
theorem augmentedForman_triangle_mono (du dv t1 t2 : Int) (h : t1 ≤ t2) :
    augmentedForman du dv t1 ≤ augmentedForman du dv t2 := by
  dsimp [augmentedForman]
  omega

/-- Symmetry of augmented Forman curvature with respect to swapping endpoints. -/
theorem augmentedForman_symm (du dv tri : Int) :
    augmentedForman du dv tri = augmentedForman dv du tri := by
  dsimp [augmentedForman]
  omega

/-- Directed 1-skeleton Forman-Ricci curvature of a directed edge `u -> v`
    with incoming degree `inDeg` at `u` and outgoing degree `outDeg` at `v`:
    `F_dir(u -> v) = 2 - inDeg - outDeg`. -/
def directedForman (inDeg outDeg : Int) : Int :=
  2 - inDeg - outDeg

/-- A directed edge has strictly negative directed Forman curvature iff
    `inDeg + outDeg > 2`. -/
theorem directedForman_neg_iff (inDeg outDeg : Int) :
    directedForman inDeg outDeg < 0 ↔ inDeg + outDeg > 2 := by
  dsimp [directedForman]
  omega

/-- Summing opposite directed Forman curvatures recovers the undirected
    1-skeleton Forman curvature `4 - (inU + outU) - (inV + outV)`. -/
theorem directedForman_pair_sum (inU outU inV outV : Int) :
    directedForman inU outV + directedForman inV outU =
      augmentedForman (inU + outU) (inV + outV) 0 := by
  dsimp [directedForman, augmentedForman]
  omega

/-! ## 2. Discrete Planar Gauss-Bonnet Degree Defect Balance -/

/-- Planar triangulation vertex degree defect relative to the flat hexagonal
    lattice coordination number `6`: `defect(d) = 6 - d`. -/
def planarDegreeDefect (d : Int) : Int :=
  6 - d

/-- A flat 6-coordinated vertex carries zero planar degree defect. -/
theorem planarDegreeDefect_hex_zero : planarDegreeDefect 6 = 0 := by
  rfl

/-- A 5-coordinated (pentagonal) vertex carries positive `+1` defect. -/
theorem planarDegreeDefect_pentagon : planarDegreeDefect 5 = 1 := by
  rfl

/-- A 7-coordinated (heptagonal) vertex carries negative `-1` defect. -/
theorem planarDegreeDefect_heptagon : planarDegreeDefect 7 = -1 := by
  rfl

/-- Any symmetric `(6 - k, 6 + k)` coordination dipole sums to zero defect. -/
theorem planarDegreeDefect_dipole_zero (k : Int) :
    planarDegreeDefect (6 - k) + planarDegreeDefect (6 + k) = 0 := by
  dsimp [planarDegreeDefect]
  omega

/-- Specialization to the canonical 5-7 disclination dipole: total defect is `0`. -/
theorem planarDegreeDefect_5_7_dipole_zero :
    planarDegreeDefect 5 + planarDegreeDefect 7 = 0 := by
  rfl

/-- Total planar degree defect summed over a finite list of vertex degrees. -/
def listDefectSum : List Int → Int
  | [] => 0
  | d :: ds => planarDegreeDefect d + listDefectSum ds

/-- Total degree defect is additive across list concatenation. -/
theorem listDefectSum_append (xs ys : List Int) :
    listDefectSum (xs ++ ys) = listDefectSum xs + listDefectSum ys := by
  induction xs with
  | nil =>
      dsimp [listDefectSum]
      omega
  | cons d ds ih =>
      dsimp [listDefectSum]
      rw [ih]
      omega

/-- Prepending any balanced `(6 - k, 6 + k)` disclination dipole leaves the
    total planar degree defect invariant. -/
theorem listDefectSum_dipole_invariant (k : Int) (xs : List Int) :
    listDefectSum ((6 - k) :: (6 + k) :: xs) = listDefectSum xs := by
  dsimp [listDefectSum, planarDegreeDefect]
  omega

/-! ## 3. Exact 2D Grid Mobius Signed-Barcode Inclusion-Exclusion -/

/-- 2D grid Mobius inversion value on a cell with cumulative rank values
    `r00, r10, r01, r11`: `m = r11 - r10 - r01 + r00`. -/
def mobius2DCell (r00 r10 r01 r11 : Int) : Int :=
  r11 - r10 - r01 + r00

/-- Exact inclusion-exclusion reconstruction of `r11` from the three prior
    corners and the 2D Mobius cell value. -/
theorem mobius2DCell_reconstruct (r00 r10 r01 r11 : Int) :
    r10 + r01 - r00 + mobius2DCell r00 r10 r01 r11 = r11 := by
  dsimp [mobius2DCell]
  omega

/-- Linearity (additivity) of the 2D Mobius cell operator. -/
theorem mobius2DCell_add (a00 a10 a01 a11 b00 b10 b01 b11 : Int) :
    mobius2DCell (a00 + b00) (a10 + b10) (a01 + b01) (a11 + b11) =
      mobius2DCell a00 a10 a01 a11 + mobius2DCell b00 b10 b01 b11 := by
  dsimp [mobius2DCell]
  omega

/-- Horizontal tiling telescoping: summing two horizontally adjacent 2D Mobius
    cells cancels the shared vertical boundary `(r10, r11)`. -/
theorem mobius2DCell_horizontal_tile (r00 r10 r20 r01 r11 r21 : Int) :
    mobius2DCell r00 r10 r01 r11 + mobius2DCell r10 r20 r11 r21 =
      mobius2DCell r00 r20 r01 r21 := by
  dsimp [mobius2DCell]
  omega

/-- Vertical tiling telescoping: summing two vertically adjacent 2D Mobius
    cells cancels the shared horizontal boundary `(r01, r11)`. -/
theorem mobius2DCell_vertical_tile (r00 r10 r01 r11 r02 r12 : Int) :
    mobius2DCell r00 r10 r01 r11 + mobius2DCell r01 r11 r02 r12 =
      mobius2DCell r00 r10 r02 r12 := by
  dsimp [mobius2DCell]
  omega

/-! ## 4. Dual-Scale Biological Hierarchy (Bridging `SocrateAI.Duality`) -/

/-- Ordered 4-level multiscale biological length hierarchy:
    `lMol <= lCell <= lNiche <= lOrgan`. -/
structure BioScaleHierarchy where
  lMol : Int
  lCell : Int
  lNiche : Int
  lOrgan : Int
  hMolCell : lMol ≤ lCell
  hCellNiche : lCell ≤ lNiche
  hNicheOrgan : lNiche ≤ lOrgan

/-- Explicit structural embedding of a biological scale hierarchy into
    `SocrateAI.Duality.EffectiveScale.ScaleHierarchy`. -/
def bioScaleToEffectiveScale (b : BioScaleHierarchy) : ScaleHierarchy :=
  { mEW := b.lMol
    mKK := b.lCell
    mString := b.lNiche
    mPlanck := b.lOrgan
    h1 := b.hMolCell
    h2 := b.hCellNiche
    h3 := b.hNicheOrgan }

/-- Transitivity: molecular length scale is bounded by niche length scale. -/
theorem bioScale_mol_le_niche (b : BioScaleHierarchy) : b.lMol ≤ b.lNiche :=
  Int.le_trans b.hMolCell b.hCellNiche

/-- Transitivity: cellular length scale is bounded by organ length scale. -/
theorem bioScale_cell_le_organ (b : BioScaleHierarchy) : b.lCell ≤ b.lOrgan :=
  Int.le_trans b.hCellNiche b.hNicheOrgan

/-- Full transitivity `lMol <= lOrgan`, established directly via
    `SocrateAI.Duality.EffectiveScale.ew_bounded_by_planck`. -/
theorem bioScale_mol_le_organ (b : BioScaleHierarchy) : b.lMol ≤ b.lOrgan :=
  ew_bounded_by_planck (bioScaleToEffectiveScale b)

/-- Biological micro-macro dual scale relation `lMicro * lMacro = lStar * lStar`,
    reusing `SocrateAI.Duality.DualScale.isDualPair`. -/
def bioDualPair (lStar lMicro lMacro : Int) : Prop :=
  isDualPair lStar lMicro lMacro

/-- Symmetry of biological dual-scale pairing, delegated to
    `SocrateAI.Duality.DualScale.dual_pair_symmetric`. -/
theorem bioDualPair_symmetric (lStar lMicro lMacro : Int)
    (h : bioDualPair lStar lMicro lMacro) : bioDualPair lStar lMacro lMicro :=
  dual_pair_symmetric lStar lMicro lMacro h

/-- Self-duality at the biological mesoscale crossover `lStar`, delegated to
    `SocrateAI.Duality.DualScale.self_dual_at_crossover`. -/
theorem bioDualPair_self_dual (lStar : Int) : bioDualPair lStar lStar lStar :=
  self_dual_at_crossover lStar

/-- Explicit product invariant `lMicro * lMacro = lStar * lStar` for any
    biological dual pair. -/
theorem bioDualPair_product_invariant (lStar lMicro lMacro : Int)
    (h : bioDualPair lStar lMicro lMacro) : lMicro * lMacro = lStar * lStar :=
  dual_product_invariant lStar lMicro lMacro h

/-! ## 5. Finite Integer Quadratic Energy & Harmonic Zero Characterization -/

/-- Two-component integer quadratic energy `grad^2 + curl^2` modeling the
    orthogonal gradient and curl energy channels of a discrete 1-cochain. -/
def intQuadEnergy (gradVal curlVal : Int) : Int :=
  gradVal * gradVal + curlVal * curlVal

/-- Non-negativity of two-component integer quadratic energy, reusing
    `SocrateAI.Core.Algebra.sum_of_squares_nonneg`. -/
theorem intQuadEnergy_nonneg (gradVal curlVal : Int) :
    0 ≤ intQuadEnergy gradVal curlVal :=
  sum_of_squares_nonneg gradVal curlVal

/-- An integer square vanishes if and only if the integer itself is zero. -/
theorem int_sq_eq_zero_iff (z : Int) : z * z = 0 ↔ z = 0 := by
  constructor
  · intro h
    rcases Int.mul_eq_zero.mp h with hz | hz <;> exact hz
  · intro h
    rw [h]
    rfl

/-- Exact harmonic zero characterization: `grad^2 + curl^2 = 0` if and only if
    both gradient and curl components vanish simultaneously. -/
theorem intQuadEnergy_eq_zero_iff (gradVal curlVal : Int) :
    intQuadEnergy gradVal curlVal = 0 ↔ gradVal = 0 ∧ curlVal = 0 := by
  constructor
  · intro h
    have hg : 0 ≤ gradVal * gradVal := int_sq_nonneg gradVal
    have hc : 0 ≤ curlVal * curlVal := int_sq_nonneg curlVal
    dsimp [intQuadEnergy] at h
    have hg0 : gradVal * gradVal = 0 := by omega
    have hc0 : curlVal * curlVal = 0 := by omega
    exact ⟨(int_sq_eq_zero_iff gradVal).mp hg0, (int_sq_eq_zero_iff curlVal).mp hc0⟩
  · rintro ⟨hg, hc⟩
    dsimp [intQuadEnergy]
    rw [hg, hc]
    rfl

/-- Finite integer-list quadratic energy: sum of squares over a list of
    integer entries. -/
def listSqEnergy : List Int → Int
  | [] => 0
  | x :: xs => x * x + listSqEnergy xs

/-- Finite integer-list quadratic energy is always non-negative. -/
theorem listSqEnergy_nonneg (xs : List Int) : 0 ≤ listSqEnergy xs := by
  induction xs with
  | nil =>
      dsimp [listSqEnergy]
      omega
  | cons x rest ih =>
      dsimp [listSqEnergy]
      have hx : 0 ≤ x * x := int_sq_nonneg x
      omega

/-- Finite integer-list quadratic energy is additive under list concatenation. -/
theorem listSqEnergy_append (xs ys : List Int) :
    listSqEnergy (xs ++ ys) = listSqEnergy xs + listSqEnergy ys := by
  induction xs with
  | nil =>
      dsimp [listSqEnergy]
      omega
  | cons x rest ih =>
      dsimp [listSqEnergy]
      rw [ih]
      omega

/-- Exact finite-list harmonic zero characterization: `listSqEnergy xs = 0`
    if and only if every element of `xs` is `0`. -/
theorem listSqEnergy_eq_zero_iff (xs : List Int) :
    listSqEnergy xs = 0 ↔ ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil =>
      constructor
      · intro _ x hx
        cases hx
      · intro _
        rfl
  | cons head tail ih =>
      constructor
      · intro h
        dsimp [listSqEnergy] at h
        have hhead_nn : 0 ≤ head * head := int_sq_nonneg head
        have htail_nn : 0 ≤ listSqEnergy tail := listSqEnergy_nonneg tail
        have hhead_sq : head * head = 0 := by omega
        have htail_e : listSqEnergy tail = 0 := by omega
        have hhead : head = 0 := (int_sq_eq_zero_iff head).mp hhead_sq
        have htail : ∀ y ∈ tail, y = 0 := ih.mp htail_e
        intro x hx
        cases hx with
        | head => exact hhead
        | tail _ hmem => exact htail x hmem
      · intro hall
        dsimp [listSqEnergy]
        have hhead : head = 0 := hall head (List.Mem.head tail)
        have htail : listSqEnergy tail = 0 :=
          ih.mpr (fun y hy => hall y (List.Mem.tail head hy))
        rw [hhead, htail]
        rfl

end SocrateAI.Biology.DiscreteRicciAndDualScale

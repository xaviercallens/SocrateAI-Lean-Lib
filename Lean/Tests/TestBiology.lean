/-
Copyright (c) 2026 SocrateAI Contributors. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: SocrateAI Team
-/

import SocrateAI.Biology.DiscreteRicciAndDualScale

namespace Tests.TestBiology

open SocrateAI.Biology.DiscreteRicciAndDualScale

-- 1. Augmented & Directed Forman-Ricci sanity checks
theorem test_k4_augmented_forman : augmentedForman 3 3 2 = 4 := rfl

theorem test_bridge_negative_forman : augmentedForman 5 5 0 < 0 :=
  (augmentedForman_neg_iff 5 5 0).mpr (by decide)

theorem test_triangle_shift :
    augmentedForman 4 4 3 - augmentedForman 4 4 1 = 3 * (3 - 1) :=
  augmentedForman_triangle_shift 4 4 1 3

theorem test_directed_forman_neg : directedForman 2 2 < 0 :=
  (directedForman_neg_iff 2 2).mpr (by decide)

-- 2. Planar degree defect & 5-7 dipole cancellation
theorem test_5_7_dipole_balance :
    planarDegreeDefect 5 + planarDegreeDefect 7 = 0 :=
  planarDegreeDefect_5_7_dipole_zero

theorem test_dipole_list_invariance :
    listDefectSum [5, 7, 6, 6] = listDefectSum [6, 6] :=
  listDefectSum_dipole_invariant 1 [6, 6]

-- 3. 2D grid Mobius inclusion-exclusion reconstruction
theorem test_mobius_reconstruct :
    3 + 5 - 2 + mobius2DCell 2 3 5 9 = 9 :=
  mobius2DCell_reconstruct 2 3 5 9

-- 4. Dual-scale biological hierarchy & reciprocity
def sampleBioHierarchy : BioScaleHierarchy :=
  { lMol := 1
    lCell := 10
    lNiche := 100
    lOrgan := 10000
    hMolCell := by decide
    hCellNiche := by decide
    hNicheOrgan := by decide }

theorem test_bio_mol_le_organ : sampleBioHierarchy.lMol ≤ sampleBioHierarchy.lOrgan :=
  bioScale_mol_le_organ sampleBioHierarchy

theorem test_bio_dual_symmetry : bioDualPair 100 1000 10 :=
  bioDualPair_symmetric 100 10 1000 rfl

-- 5. Quadratic & list energy non-negativity and zero characterization
theorem test_quad_energy_zero_iff :
    intQuadEnergy 0 0 = 0 :=
  (intQuadEnergy_eq_zero_iff 0 0).mpr ⟨rfl, rfl⟩

theorem test_list_energy_nonneg : 0 ≤ listSqEnergy [-3, 0, 4] :=
  listSqEnergy_nonneg [-3, 0, 4]

end Tests.TestBiology

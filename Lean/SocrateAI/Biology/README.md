# `SocrateAI.Biology` Domain (`Organon Biosymbolicum` Formal Bridge)

This domain integrates pure Lean 4 algebraic and combinatorial formalizations from
[`SocrateAI-Scientific-OrganonBiosymbolicum`](https://github.com/xaviercallens/SocrateAI-Scientific-OrganonBiosymbolicum)
into `SocrateAI-Lean-Lib`, directly bridging existing modules in
`SocrateAI.Core.Algebra`, `SocrateAI.Duality.DualScale`, and
`SocrateAI.Duality.EffectiveScale`.

---

## Module: `DiscreteRicciAndDualScale.lean`

- **Dependencies:** Pure Lean 4 core + `SocrateAI.Core.Algebra`, `SocrateAI.Duality.DualScale`, `SocrateAI.Duality.EffectiveScale` (zero Mathlib imports).
- **Declarations (exact separate accounting):**
  - **Public definitions & structures (10 total: 9 `def` + 1 `structure`):** `augmentedForman`, `directedForman`, `planarDegreeDefect`, `listDefectSum`, `mobius2DCell`, `BioScaleHierarchy` (`structure`), `bioScaleToEffectiveScale`, `bioDualPair`, `intQuadEnergy`, `listSqEnergy`.
  - **Public theorems (29 in `DiscreteRicciAndDualScale.lean` + 11 unit tests in `Tests/TestBiology.lean`):** covering augmented & directed Forman-Ricci sign/monotonicity/pairing, planar degree-6 defect and disclination dipole invariance, exact 2D grid Mobius inclusion-exclusion and cell tiling, multiscale biological hierarchy transitivity (`lMol <= lCell <= lNiche <= lOrgan`) and dual-scale reciprocity (`lMicro * lMacro = lStar * lStar`), and quadratic / finite-list square energy non-negativity and exact harmonic zero characterization.

---

## Honest Scope Statement (Rule `17-1`)

Every theorem in `SocrateAI.Biology.DiscreteRicciAndDualScale` is an **exact integer-arithmetic or finite-list algebraic theorem** proved in Lean 4 core (`Int` / `List`):

- Curvature theorems formalize the **integer combinatorial expressions** `4 - du - dv + 3 * tri` and `2 - inDeg - outDeg`, not continuum Riemannian manifolds or real-valued Wasserstein transport.
- Defect theorems formalize **integer coordination defects** `6 - d` and list sums, not triangulated manifold embeddings.
- Energy theorems formalize **integer sums of squares** (`grad^2 + curl^2` and `List Int` square sums), not real Hilbert-space Hodge operators or spectral decompositions.
- Scale hierarchy and dual-scale theorems formalize **ordered integer inequalities and integer product reciprocity**, bridging `SocrateAI.Duality.EffectiveScale` and `SocrateAI.Duality.DualScale`.
- **Zero medical, clinical, diagnostic, or empirical biological claims** are asserted by these formal proofs.

---

## Verification

With the repository Lake configuration (`lean-toolchain` pinned to `leanprover/lean4:v4.32.2`):

```bash
lake build SocrateAI.Biology.DiscreteRicciAndDualScale
lake build Tests.TestBiology
```

Because this module and its three `SocrateAI` imports use pure Lean 4 core without external Mathlib imports, it also compiles directly under standalone `lean` (verified with `leanprover/lean4:v4.36.0`, 0 errors, 0 warnings, standard axioms only).

---

## References (Rule `21-2`)

- Sreejith, R. P., Mohanraj, K., Jost, J., Saucan, E., & Samal, A. (2016). Forman curvature for complex networks. *Journal of Statistical Mechanics: Theory and Experiment*, 2016(6), 063206. DOI: `10.1088/1742-5468/2016/06/063206`.
- Samal, A., Sreejith, R. P., Gu, J., Liu, S., Saucan, E., & Jost, J. (2018). Comparative analysis of two discretizations of Ricci curvature for complex networks. *Scientific Reports*, 8, 8650. DOI: `10.1038/s41598-018-27001-3`.
- Saucan, E., Sreejith, R. P., Vivek-Ananth, R. P., Jost, J., & Samal, A. (2019). Discrete Ricci curvatures for directed networks. *Chaos, Solitons & Fractals*, 118, 347–360. DOI: `10.1016/j.chaos.2018.11.031`.
- Botnan, M. B., Oppermann, S., & Oudot, S. (2022). Signed barcodes for multi-parameter persistence via rank decompositions and stability of signed matchings. *SoCG 2022* / `arXiv:2107.06800`.
- Polchinski, J. (1998). *String Theory, Volume I*. Cambridge University Press. DOI: `10.1017/CBO9780511816079`.

# 2026-02-05 Correct slide arguments (vs `document/causaltextbook.pdf`)

Scope: check definitional/formula consistency of `slide/*.Rmd` against `document/causaltextbook.pdf` (the course textbook PDF in this repo), and list concrete places to correct/update.

Notation for textbook references below: I cite the PDF page marker that appears in the extracted text, e.g. “p. 50/319”, and when visible the equation number (e.g. (2.5)).

## High priority (affects definitions / main formulas)

### `slide/3_neyman_inference.Rmd`

- Sample variance estimators incorrectly condition on `W_i` instead of treatment assignment.
  - Lines 118–122: `s_0^2` and `s_1^2` are defined using `i: W_i = 0/1`. These should be `i: Z_i = 0/1` (control vs treated) because they are estimating variation of `Y_i^*(0)` and `Y_i^*(1)` under assignment-based uncertainty.
  - Textbook anchor: Neyman variance discussion follows Fisher section; see around p. 51–53/319 for the variance decomposition and the “cannot estimate S_10^2” logic.

- Unbiasedness justification is phrased in a way that does not match the textbook’s derivation.
  - Line 91: “Because E(D_i)=0, by unconfoundedness … unbiased.” The textbook derivation is specific to the completely randomized assignment mechanism (moments of `Z_i` under complete randomization), not a generic statement of unconfoundedness.
  - Textbook anchor: completely randomized experiment setup around p. 45–53/319.

### `slide/4_regression_methods.Rmd`

- Conditional mean/variance notation drops the conditioning argument.
  - Lines 99–108: “for each covariate value w” but then `\mu_1` and `\sigma_1^2` appear without `(w)` (also `\sigma_1^2` line says `\mathbb{V}[Y_i^*(1)|W_i=w]` but the left-hand side is missing `(w)`).
  - Fix: use `\mu_1(w)`, `\sigma_1^2(w)` (and analogous objects) consistently.

- Neyman-style sample variances use the wrong centering.
  - Lines 213–214: `s_0^2` and `s_1^2` use `(Y_i - \overline{Y})^2`; they should use group means `(Y_i - \overline{Y}_0)^2` and `(Y_i - \overline{Y}_1)^2`.
  - Textbook anchor: OLS equals difference in means and robust variance expression around p. 60–62/319, including eq. (2.7) on p. 62/319.

### `slide/5_stratified_random_experiments.Rmd`

- Within-stratum control mean is computed over the wrong stratum indicator.
  - Line 144: second summation uses `i: G_{ig} = 0` for the control mean, but it should be `i: G_{ig} = 1` (within the same stratum `g`), with `(1 - Z_i)` selecting controls.
  - Textbook anchor: stratified randomized assignment mechanism definitions around p. 28–29/319 (chapter 1 end).

### `slide/6_clustered_random_experiments.Rmd`

- Variance formula for cluster-level outcomes is missing a square.
  - Lines 120–121: `s_{Ct}^2` is defined as a sum of centered terms without squaring; it should be a sum of squared deviations to be a variance.

- Cluster-robust covariance “bread” matrix uses an inconsistent term.
  - Lines 151–179: the matrix uses `[[1, Z_i],[Z_i, Z_i]]`; the bottom-right element should be `Z_i^2` to match the general formula (binary implies equality but the expression should be correct on its own).
  - Textbook anchor: clustered randomized experiment is described around p. 47/319.

### `slide/10_assignment_mechanism_with_noncompliers.Rmd`

- Compliance share notation typo.
  - Line 227: `\pi_{nt}` is used for noncompliers in the one-sided section; should be `\pi_{nc}` (or rename consistently).

- ITT variance estimator uses variance labels inconsistent with the estimand.
  - Lines 243–244: `\widehat{\mathbb{V}}(\widehat{ITT}_D)` uses `s_{W,0}^2`, `s_{W,1}^2`; these should be variance components for `D` (receipt), not `W`.

- Summation index notation typo that changes meaning.
  - Lines 266–271: use `\sum_{i: G_i = co}` (currently appears as `\sum_{i = 1: G_i = co}` in places).

- Textbook anchor: noncompliers and exclusion restrictions are around p. 110–118/319 (chapter 4; eqs. (4.2)–(4.4) appear in the extracted text around p. 110–117/319).

### `slide/11_regression_discontinuity_design_sharp.Rmd`

- Observed outcome formula is incorrect (and uses an undefined symbol in this file).
  - Line 94: `Y_i = Z_i Y_i^*(1) + (1 - D_i) Y_i^*(0)` should be `Y_i = Z_i Y_i^*(1) + (1 - Z_i) Y_i^*(0)`; `D_i` is not defined in sharp RDD.
  - Textbook anchor: sharp RD local polynomial section around p. 171–176/319 (chapter 6).

- Leading bias/variance decomposition has sign/indexing mistakes.
  - Lines 337–350: `\mathcal{B}_+` is repeated where `\mathcal{B}_-` is intended; variance pieces for left/right are written with subtraction where the leading variance for a difference is additive.
  - Textbook anchor: chapter 6 bias/variance and bandwidth expressions around p. 171–176/319.

### `slide/12_regression_discontinuity_design_advanced.Rmd`

- `glance.rdrobust` mis-reports polynomial orders.
  - Lines 57–60: `order.regression = object$q` and `order.bias = object$q`; `order.regression` should map to `p` and `order.bias` to `q`.

- Symbol conflict: `\tau_{fs}` is used for the fuzzy-RD first stage, but elsewhere `\tau_{fs}` denotes the finite-sample ATE.
  - Fix: rename fuzzy-RD first stage to something like `\tau_{1st}` (or similar) to avoid conflicting with earlier chapters.
  - Textbook anchor: fuzzy RDD section around p. 186–191/319 (chapter 7).

### `slide/13_difference_in_difference_2by2.Rmd`

- Repeated cross-section potential outcomes omit time indexing, which conflicts with the DID setup in the textbook.
  - Lines 74–75: `Y_i^*(0), Y_i^*(1)` should be time indexed (e.g., `Y_{it}^*(0)`, `Y_{it}^*(1)`) for DID arguments.
  - Textbook anchor: DID assumptions are indexed around p. 228–233/319 (no anticipation, parallel trends).

- DID decomposition contains a zero-term typo.
  - Line 133: `E[Y_i^*(0)|G=1,T=1] - E[Y_i^*(0)|G=1,T=1]` should compare `T=1` vs `T=0` (otherwise it is identically 0).

- Parallel trends display equation has bracket inconsistencies.
  - Lines 145–148: clean up brackets and ensure both sides are well formed.

### `slide/14_difference_in_difference_multiperiod.Rmd`

- Time index set typo.
  - Line 92: `t ∈ {1, T}` should be `t ∈ {1, …, T}`.

- Uniform confidence interval statement uses the wrong inequality direction.
  - Lines 434–435: coverage should be “at least” \(1-\alpha\), not “no greater than” \(1-\alpha\).
  - Textbook anchor: uniform confidence interval / pre-trends testing around p. 262–263/319.

### `slide/15_synthetic_control_method.Rmd`

- Factor-model “perfect match” conditions have incorrect indices/objects.
  - Lines 194–199: the perfect pre-fit should be `\sum_{i=2}^{N+1} w_i^* Y_{it}^*(0) = Y_{1t}^*(0)` for all `t ≤ T_0` (the current line uses `Y_i^*(0)` without `t`).
  - Lines 206–209: the unobserved-factor term should involve `\sum w_i^* \mu_i` (currently missing weights).
  - Textbook anchor: SCM section with the linear factor model eq. (9.7) on p. 249/319 and the following derivations through p. 254/319.

## Medium priority (typos, presentation correctness, link integrity)

### `slide/2_fisher_pvalue.Rmd`

- Line 76: `\overline{Y}_c^{ob}` should be `\overline{Y}_c^{obs}`.
- Textbook anchor: Fisher p-value eq. (2.5) on p. 50/319.

### `slide/6_clustered_random_experiments.Rmd`

- Line 79: `\overline{Z}_g = \{0, 1\}` should be `\overline{Z}_g \in \{0, 1\}`.

### `slide/index.Rmd`

- Lines 18–24: links are out of sync with actual slide filenames in `slide/`.
  - Example: `index.Rmd` links “Noncompliers” to `8_assignment_mechanism_with_noncompliers.html`, but the actual file is `10_assignment_mechanism_with_noncompliers.html`.
  - Same pattern for RDD and DID and later slides (index uses 9–14; actual files are 11–16).

## Not covered by `causaltextbook.pdf` (cannot check “relative to textbook”)

### `slide/16_shift_share_design.Rmd`

I did not find a corresponding shift-share chapter/section in `document/causaltextbook.pdf` in the extracted content (the PDF’s later chapters shown in the text extraction focus on DID, SCM, and references/index). Therefore I cannot validate the shift-share identifying assumptions “relative to the textbook PDF”.

Internal consistency issues to fix regardless:

- Line 103: share notation flips indices (`z_{kl}` vs `z_{lk}`) compared with earlier definitions.
- Lines 126–137: defines `x_{lt} = Σ_k z_{lkt} g_{lkt}`, then decomposes `g_{lkt} = g_{kt} + \tilde g_{lkt}`; the subsequent identification assumptions should be made consistent with either a pure “shock-view” (`g_{kt}` exogenous) or “share-view” (`z` exogenous) exposition.
- Lines 189–193: the “two industries and one time” example mixes `B_t` and `B_l` indexing in the first stage.


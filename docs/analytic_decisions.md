# Analytic Decisions Log

## SURROUND Service Utilization Analysis

This document records key analytic decisions made during the analysis and the reasoning behind each.

---

### 1. Primary model selection: GEE over GLMM

**Decision:** GEE with logit link and exchangeable working correlation was selected as the primary model for the journal manuscript. GLMM results are documented internally but not reported in the paper.

**Reasoning:** The research question concerns population-level utilization patterns, not individual-level risk. GEE directly estimates population-averaged effects. Additionally, outcome prevalence was high (49% to 80%), causing GLMM conditional odds ratios to be substantially inflated due to the non-collapsibility of the odds ratio combined with large between-person heterogeneity (random intercept variance = 2.75). The GLMM estimates were technically correct but not the appropriate effect measure for the research question.

### 2. Wave modeled as categorical, not continuous

**Decision:** Wave entered as a 7-level factor (baseline as reference) rather than a linear or polynomial term.

**Reasoning:** The utilization trajectory was nonlinear (sharp rise from baseline to 3 months, plateau through 9 months, decline, then partial rebound at 18 months). A linear time term would misrepresent this pattern.

### 3. Contact-gated utilization rule

**Decision:** A service was coded as utilized if days > 0, or if both contact = Yes and cont = Yes.

**Reasoning:** Relying on days alone would miss participants who reported making and continuing contact but did not report a specific number of days. The dual-condition rule captures engagement that might not be recorded in the days variable.

### 4. CTQ fallback to anyace

**Decision:** For 3 participants missing CTQ data, the anyace composite was used as a substitute for childhood trauma classification.

**Reasoning:** Excluding these participants would reduce the sample unnecessarily. The anyace variable captures overlapping constructs (adverse childhood experiences) and was collected during the same Phase II enrollment.

### 5. Education missingness

**Decision:** Six participants with missing education data were excluded from adjusted models (covariate-complete case analysis).

**Reasoning:** Multiple imputation was considered disproportionate for 6 observations (2% of the sample). The exclusion reduced the sample from 284 to 280 participants and from 1,469 to 1,454 person-waves.

### 6. Exchangeable working correlation

**Decision:** Exchangeable (compound symmetry) working correlation was the primary specification, with independence as sensitivity.

**Reasoning:** Exchangeable assumes constant within-person correlation across all wave pairs, which is a reasonable approximation for a 7-wave design with 3-month intervals. The sandwich variance estimator ensures valid inference regardless of whether this assumption holds exactly. Sensitivity analysis confirmed stable estimates under independence.

### 7. Interaction testing approach

**Decision:** Wave-by-covariate interactions tested one at a time (not simultaneously) with Holm correction for four comparisons.

**Reasoning:** Including all four interactions simultaneously would add 24 parameters to the model (6 wave contrasts x 4 covariates), creating estimation instability with this sample size. One-at-a-time testing with Holm correction controls the family-wise error rate while maintaining power.

### 8. No inverse probability weighting

**Decision:** IPW was not applied despite the MCAR assumption of GEE.

**Reasoning:** Covariate distributions were stable across waves (trauma: 51.5% to 55.6%, depression: 12.4% to 15.8%, poverty: 19.9% to 24.6%, education: 37.2% to 41.9%), providing indirect evidence against strong differential attrition by measured covariates. This is noted as a limitation in the manuscript.

### 9. Modified Poisson as internal documentation only

**Decision:** Modified Poisson risk ratios were computed for the internal analysis documentation but are not reported in the journal manuscript.

**Reasoning:** The manuscript focuses on a single, clearly defined primary model (GEE). Including multiple effect measures (ORs and RRs) would complicate interpretation without adding substantive insight for the CM prevention audience. The modified Poisson results are available in the full analysis documentation.

# Project SURROUND: Service Utilization Analysis

## Longitudinal Service Engagement Among Families at Risk of Child Maltreatment

[![R](https://img.shields.io/badge/R-4.4.2-blue.svg)](https://www.r-project.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

### Overview

This repository contains the analytic code, output, and manuscript materials for a secondary analysis of service utilization data from **Project SURROUND**, a prospective cohort study of perinatal child maltreatment (CM) risk screening and referral to community-based preventive services.

**Study site:** Barnes-Jewish Hospital and affiliated institutions, BJC Health System, St. Louis, Missouri

**Parent grant:** Center for Innovation in Child Maltreatment Policy, Research, and Training (CICM; NICHD HD096719)

### Research Question

Among families identified as at risk through perinatal birth record screening, what is the trajectory of preventive service utilization over 18 months, and do baseline characteristics (childhood trauma, depression, community poverty, maternal education) predict differential engagement?

### Key Findings

- Utilization rose from **48.7%** at baseline to **80.6%** at 3 months and remained above 69% through 18 months
- **Childhood trauma history** was the only significant predictor of utilization (OR = 1.69, 95% CI: 1.17-2.42, p = .005)
- Utilization trajectories did not differ by any baseline covariate (all interaction p > .43 after Holm correction)
- WIC was the most utilized service at every assessment wave

---

## Repository Structure

```
surround-service-utilization/
|
├── README.md
├── LICENSE
├── .gitignore
│
├── code/
│   ├── SURROUND_GEE_Analysis.Rmd        # Primary analysis (R Markdown)
│   ├── requirements.R                    # Package installation script
│   └── utils.R                           # Helper functions
│
├── output/
│   ├── figures/
│   │   ├── fig1_utilization_trajectory.png
│   │   ├── efig1_service_specific.png
│   │   └── efig2_marginal_predicted.png
│   │
│   └── tables/
│       ├── table1_baseline_characteristics.csv
│       ├── table2_gee_results.csv
│       ├── etable1_service_by_wave.csv
│       ├── etable2_interaction_screening.csv
│       └── etable3_correlation_sensitivity.csv
│
├── manuscript/
│   ├── SURROUND_Manuscript.docx
│   └── SURROUND_Supplement.docx
│
└── docs/
    ├── codebook.md                       # Variable definitions
    └── analytic_decisions.md             # Key analytic decisions log
```

---

## Analytic Approach

### Primary Model

Generalized Estimating Equations (GEE) with:
- **Link:** logit
- **Family:** binomial
- **Working correlation:** exchangeable
- **Standard errors:** robust (sandwich)
- **Software:** R 4.4.2, `geepack` package

### Outcome

Binary indicator of any service utilization at each wave (contact-gated rule across 11 service types).

### Covariates (all baseline, time-invariant)

| Variable | Measure | Coding |
|----------|---------|--------|
| Childhood trauma | CTQ-SF (Bernstein et al., 2003) | 1 = any domain endorsed |
| Depression | EPDS (Cox et al., 1987) | 1 = score >= 13 |
| Community poverty | Census-derived ZIP indicator | 1 = poverty-area ZIP |
| Education | Birth record | 1 = some college or higher |

### Sample

- **Phase II cohort:** 307 participants
- **Analytic sample:** 280 participants, 1,454 person-wave observations
- **Waves:** 7 (baseline, 3, 6, 9, 12, 15, 18 months)
- **Median waves per participant:** 6 (IQR: 4-7)

---

## Reproducibility

### Requirements

```r
source("code/requirements.R")
```

### Data Access

The SURROUND dataset contains protected health information and is not publicly available. De-identified data may be available upon reasonable request to the study PIs with appropriate IRB approval and data use agreement.

### Running the Analysis

1. Place the SAS dataset (`surround10label.sas7bdat`) in a local directory
2. Update the file path in `SURROUND_GEE_Analysis.Rmd`
3. Knit the R Markdown file

---

## Diagnostics Performed

| Check | Result |
|-------|--------|
| Outcome prevalence | 48.9% to 80.3% across waves |
| Multicollinearity (GVIF) | All < 2.5 |
| Complete separation | No zero cells |
| Working correlation sensitivity | Stable under exchangeable vs. independent |
| Modified Poisson validity | All predictions in [0, 1] |
| Differential attrition | Covariate distributions stable across waves |

---

## Citation

If you use this code or reference this analysis, please cite:

> [Authors]. Service utilization patterns over 18 months among families identified through perinatal child maltreatment risk screening. [Manuscript in preparation].

---

## Contact

For questions about the analysis code, contact: **g.vijay@wustl.edu**

For questions about Project SURROUND or data access, contact the study PIs through the Center for Innovation in Child Maltreatment Policy, Research, and Training (CICM), Washington University in St. Louis.

---

## Funding

This research was supported by the Eunice Kennedy Shriver National Institute of Child Health and Human Development (NICHD HD096719).

# Codebook: SURROUND Service Utilization Analysis

## Source Dataset

- **File:** `surround10label.sas7bdat`
- **Rows:** 399 (full sample), 307 (Phase II)
- **Columns:** 1,093

---

## Participant Identifier

| Variable | Description | Type |
|----------|-------------|------|
| `identno` | Unique participant ID | Numeric |
| `phaseII` | Phase II enrollment flag (1 = enrolled) | Binary |

## Outcome Variables

### Contact-Gated Utilization Rule

For each service (`svc`) at each timepoint (`tp`), three raw variables are used:

| Pattern | Description | Example |
|---------|-------------|---------|
| `{tp}{svc}contact` | Did participant make contact with this service? | `Ph02Hvcontact` |
| `{tp}{svc}cont` | Did participant continue using this service? | `Ph02Hvcont` |
| `{tp}{svc}*days` | Number of days of service use | `Ph02Hvdays` |

**Utilization coding:**
- `1` (utilized): days > 0, OR (contact = Yes AND cont = Yes)
- `0` (not utilized): service info observed but neither condition met
- `NA` (missing): no service information at that wave

### Timepoints

| Code | Label | Months |
|------|-------|--------|
| Ph02 | Baseline | 0 |
| FU03 | 3 months | 3 |
| FU06 | 6 months | 6 |
| FU09 | 9 months | 9 |
| FU12 | 12 months | 12 |
| FU15 | 15 months | 15 |
| FU18 | 18 months | 18 |

### Services (11 types)

| Code | Full Name |
|------|-----------|
| Hv | Home Visiting |
| Mh | Mental Health |
| SUD | Substance Use Treatment |
| Cm | Case Management |
| ParEd | Parent Education |
| Pcafe | Parent Cafes |
| IPV | IPV Services |
| Rc | Reproductive Care |
| WIC | WIC Program |
| STLCris | Crisis Nursery |
| Fb | Fussy Baby Network |

## Baseline Covariates

| Variable | Source | Coding | N (yes) | N (no) | N (missing) |
|----------|-------|--------|---------|--------|-------------|
| `basedep` | EPDS >= 13 at Phase I | 1 = depressed | 44 | 263 | 0 |
| `CTQ_Positive` | CTQ-SF at Phase II | 1 = trauma endorsed | 160 | 147 | 0* |
| `anyace` | FHAM composite | 1 = ACE endorsed | Fallback for 3 missing CTQ | -- | -- |
| `commpov` | Census ZIP linkage | 1,2 = poverty area; 0 = not | 69 | 238 | 0 |
| `educ` | Birth record | >= 3 = higher education | 106 | 195 | 6 |

*After CTQ/anyace fallback, no participants had missing trauma data.

## Derived Variables (created in analysis)

| Variable | Derivation |
|----------|------------|
| `childhood_trauma` | Factor: "Trauma history" if CTQ_Positive=1 or (CTQ missing and anyace=1) |
| `depression` | Factor: "Depressed" if basedep=1 |
| `poverty_binary` | Factor: "Yes" if commpov in {1,2} |
| `education_binary` | Factor: "Higher" if educ >= 3 |
| `any_service_util` | 1 if any of 11 services utilized at that wave |
| `pid_numeric` | Integer version of participant_id for geeglm |

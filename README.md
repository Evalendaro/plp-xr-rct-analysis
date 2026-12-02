# Extended Reality used in the Treatment of Phantom Limb Pain (RCT Analysis)

[![PAIN 2025](https://img.shields.io/badge/PAIN%20%282025%29-10.1097%2Fj.pain.0000000000003384-blue)](https://doi.org/10.1097/j.pain.0000000000003384)
[![OSF DOI](https://img.shields.io/badge/OSF-10.17605%2FOSF.IO%2F86CBM-337ab7)](https://doi.org/10.17605/OSF.IO/86CBM)
[![ClinicalTrials.gov](https://img.shields.io/badge/ClinicalTrials.gov-NCT03112928-brightgreen)](https://clinicaltrials.gov/study/NCT03112928)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[![Statistical Analysis Plan: Trials 2022](https://img.shields.io/badge/SAP%20%7C%20Trials%20%282022%29-10.1186%2Fs13063--021--05962--7-purple)](https://doi.org/10.1186/s13063-021-05962-7)
[![Study Protocol: BMJ Open 2018](https://img.shields.io/badge/Protocol%20%7C%20BMJ%20Open%20%282018%29-10.1136%2Fbmjopen--2017--021039-purple)](https://doi.org/10.1136/bmjopen-2017-021039)

## Project Hub

This repository contains the MATLAB scripts and pre-imputed workspace implementing the pre-specified statistical analyses for our international multicenter, double-blind randomized controlled trial (`NCT03112928`):

| Resource | Description | Link / DOI |
| :--- | :--- | :--- |
| **Primary Results Article (2025)** | *Pain*, 166(3):571–586 — Open Access (CC-BY 4.0) | [10.1097/j.pain.0000000000003384](https://doi.org/10.1097/j.pain.0000000000003384) · [PMID 39250328](https://pubmed.ncbi.nlm.nih.gov/39250328/) · [PMC11808706](https://pmc.ncbi.nlm.nih.gov/articles/PMC11808706/) |
| **Statistical Analysis Plan (2022)** | *Trials*, 23(1):138 — Pre-specified analysis plan implemented by this codebase | [10.1186/s13063-021-05962-7](https://doi.org/10.1186/s13063-021-05962-7) · [PMID 35152915](https://pubmed.ncbi.nlm.nih.gov/35152915/) · [PMC8842736](https://pmc.ncbi.nlm.nih.gov/articles/PMC8842736/) |
| **Study Protocol (2018)** | *BMJ Open*, 8(7):e021039 — Trial design, eligibility, interventions & outcomes | [10.1136/bmjopen-2017-021039](https://doi.org/10.1136/bmjopen-2017-021039) · [PMID 30012784](https://pubmed.ncbi.nlm.nih.gov/30012784/) · [PMC6082487](https://pmc.ncbi.nlm.nih.gov/articles/PMC6082487/) |
| **Trial Registration** | Pre-registered clinical trial record | [ClinicalTrials.gov NCT03112928](https://clinicaltrials.gov/study/NCT03112928) |
| **Archival Code Repository** | Official OSF archive mirrored bit-for-bit here | [osf.io/86cbm](https://osf.io/86cbm/) · [10.17605/OSF.IO/86CBM](https://doi.org/10.17605/OSF.IO/86CBM) |

> **Archival Mirror Note:** This GitHub repository mirrors the official Open Science Framework (OSF) project at [osf.io/86cbm](https://osf.io/86cbm/) (DOI: [10.17605/OSF.IO/86CBM](https://doi.org/10.17605/OSF.IO/86CBM)). All MATLAB scripts and the pre-imputed workspace file are bit-for-bit identical to the OSF archive.

---

## Overview

In this international multicenter, double-blind randomized controlled trial (9 outpatient clinics across 7 countries; `N = 81` randomized, `N = 80` ITT population), we compared **Phantom Motor Execution (PME)** against **Phantom Motor Imagery (PMI)** aided by extended reality (AR/VR) for treating chronic phantom limb pain (PLP). Both therapies led to substantial reductions in PLP (64.5% in PME and 68.2% in PMI, with ~70% of participants experiencing a clinically meaningful pain reduction of >50%), without evidence of superiority of overt execution over motor imagery.

---

## Trial Publications & Prior Work

### Primary Results Article (*Pain*, 2025)
Lendaro, E., Van der Sluis, C. K., Hermansson, L., Bunketorp-Käll, L., Burger, H., Keesom, E., Widehammar, C., Munoz-Novoa, M., McGuire, B. E., O'Reilly, P., Earley, E. J., Iqbal, S., Kristoffersen, M. B., Stockselius, A., Gudmundson, L., Hill, W., Diers, M., Turner, K. L., Weiss, T., & Ortiz-Catalan, M. (2025). Extended reality used in the treatment of phantom limb pain: a multicenter, double-blind, randomized controlled trial. *Pain*, 166(3), 571–586.
* **DOI:** [10.1097/j.pain.0000000000003384](https://doi.org/10.1097/j.pain.0000000000003384) · **PubMed:** [PMID 39250328](https://pubmed.ncbi.nlm.nih.gov/39250328/) · **Open Access Full Text:** [PMC11808706](https://pmc.ncbi.nlm.nih.gov/articles/PMC11808706/)

### Statistical Analysis Plan (*Trials*, 2022)
The MATLAB analysis pipeline in `code/` implements the pre-specified confirmatory, imputation, sensitivity, ANCOVA, and subgroup analyses published prior to data analysis in:

Lendaro, E., Earley, E. J., & Ortiz-Catalan, M. (2022). Statistical analysis plan for an international, double-blind, randomized controlled clinical trial on the use of phantom motor execution as a treatment for phantom limb pain. *Trials*, 23(1), 138.
* **DOI:** [10.1186/s13063-021-05962-7](https://doi.org/10.1186/s13063-021-05962-7) · **PubMed:** [PMID 35152915](https://pubmed.ncbi.nlm.nih.gov/35152915/) · **Open Access Full Text:** [PMC8842736](https://pmc.ncbi.nlm.nih.gov/articles/PMC8842736/)

### Study Protocol (*BMJ Open*, 2018)
The multicenter, double-blind clinical trial design, eligibility criteria, PME/PMI intervention procedures, and outcome assessment schedule were pre-published in:

Lendaro, E., Hermansson, L., Burger, H., Van der Sluis, C. K., McGuire, B. E., Pilch, M., Bunketorp-Käll, L., Kulbacka-Ortiz, K., Rignér, I., Stockselius, A., Gudmundson, L., Widehammar, C., Hill, W., Geers, S., & Ortiz-Catalan, M. (2018). Phantom motor execution as a treatment for phantom limb pain: protocol of an international, double-blind, randomised controlled clinical trial. *BMJ Open*, 8(7), e021039.
* **DOI:** [10.1136/bmjopen-2017-021039](https://doi.org/10.1136/bmjopen-2017-021039) · **PubMed:** [PMID 30012784](https://pubmed.ncbi.nlm.nih.gov/30012784/) · **Open Access Full Text:** [PMC6082487](https://pmc.ncbi.nlm.nih.gov/articles/PMC6082487/)

---

## Repository Contents

```text
.
├── code/                           # MATLAB scripts for data loading, imputation, statistical analyses, and plotting
│   ├── main.m                      # Main entry point orchestrating all 11 analysis stages
│   ├── load_data.m                 # Raw Excel data ingestion and formatting
│   ├── missingness_imputation.m    # Missingness analysis and stochastic imputation
│   ├── primary_secondary_ITT.m     # Primary and secondary outcomes (Intention-to-Treat)
│   ├── primary_secondary_PP.m      # Primary and secondary outcomes (Per-Protocol)
│   ├── exploratory_analyses.m      # Exploratory outcomes analyses
│   ├── sensitivity_analyses.m      # Sensitivity analyses
│   ├── ancova_analyses.m           # ANCOVA models
│   ├── subgroup_analyses*.m        # Subgroup analyses (ITT, PP, amputation level)
│   ├── odds_ratios.m               # Odds ratios calculation
│   ├── Exponential_Decay.m         # Exponential decay modeling of pain trajectories
│   ├── Bayes_Factor_10.m           # Bayes factor calculations (with bfFromF.m, bfFromR2.m)
│   └── ...                         # Plotting, table export, and helper utilities (40 scripts total)
├── workspace2023-01-21 111215.mat  # Saved pre-imputed MATLAB workspace for exact manuscript replication
├── CITATION.cff                    # Machine-readable citation metadata
└── LICENSE                         # MIT License
```

The raw trial dataset (`data_for_stats_v3.xlsx`) is available as supplementary material to the published article in *Pain*.

---

## Prerequisites

* **MATLAB R2021a or later** (analyses in the published manuscript were run with MATLAB R2023b / version 23.2.0).
* Add the repository and `code/` directory to your MATLAB path using `addpath`.

---

## Running the Analyses

Open `code/main.m` in MATLAB and execute the cells sequentially as needed.

### Option 1: Direct Replication of Manuscript Results (Pre-Imputed Workspace)

For exact replication of the published results, load the pre-imputed workspace included in this repository:

```matlab
addpath(pwd);
addpath(fullfile(pwd, 'code'));
load('workspace2023-01-21 111215.mat'); % Load saved pre-imputed workspace
```

Then skip the data loading and stochastic imputation cells in `code/main.m` and run the analysis cells below.

### Option 2: Starting from Raw Data

To run the full pipeline from scratch, download the supplementary Excel dataset (`data_for_stats_v3.xlsx`) from the *Pain* article, place it in your working folder, and run:

```matlab
file = [folder 'data_for_stats_v3.xlsx'];
load_data(); % Load and format raw data
```

When starting from raw data, run the `missingness_imputation()` cell before running the downstream analyses.

### Analysis Stages in `code/main.m`

Each cell in `code/main.m` corresponds to a stage of the analysis pipeline:

1. **Baseline Data Distribution** (`baselinedata_distribution.m`)
2. **Primary and Secondary Analyses** — Intention-to-Treat and Per-Protocol (`primary_secondary_ITT.m`, `primary_secondary_PP.m`)
3. **Exploratory Analyses** (`exploratory_analyses.m`)
4. **Sensitivity Analyses** (`sensitivity_analyses.m`)
5. **ANCOVA Analyses** (`ancova_analyses.m`)
6. **Subgroup Analyses** (`subgroup_analyses.m`, `subgroup_analysesITT.m`, `subgroup_analysesPP.m`, `subgroup_ampLevelITT.m`, `treatment_frequency.m`)
7. **Odds Ratios** (`odds_ratios.m`)
8. **Trend Plotting** (`plotting_trends_mean.m`, `plotting_trends_median.m`, `print_subgroup_*.m`)
9. **Exponential Decay Modeling** (`Exponential_Decay.m`)
10. **Bayes Factor Calculation** (`Bayes_Factor_10.m`, `bfFromF.m`, `bfFromR2.m`)
11. **Saving Results**

Results (Excel statistical reports and saved `.mat` workspaces) are automatically written to timestamped `* Results/` directories created at the start of `code/main.m`. Ensure folder paths match your local directory structure before running.

---

## License

This code is released under the [MIT License](LICENSE) (Copyright © 2024 Eva Lendaro, Eric J. Earley), matching the license on [OSF](https://osf.io/86cbm/). Individual third-party MATLAB utility functions included in `code/` retain their respective copyright notices where present.

# Extended Reality used in the Treatment of Phantom Limb Pain (RCT Analysis)

[![PAIN 2025](https://img.shields.io/badge/PAIN%20%282025%29-10.1097%2Fj.pain.0000000000003384-blue)](https://doi.org/10.1097/j.pain.0000000000003384)
[![OSF DOI](https://img.shields.io/badge/OSF-10.17605%2FOSF.IO%2F86CBM-337ab7)](https://doi.org/10.17605/OSF.IO/86CBM)
[![ClinicalTrials.gov](https://img.shields.io/badge/ClinicalTrials.gov-NCT03112928-brightgreen)](https://clinicaltrials.gov/study/NCT03112928)
[![Trial Publications](https://img.shields.io/badge/Trial%20Publications-7%20Peer--Reviewed%20Papers-orange)](#trial-publications--project-impact)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[![Study Protocol: BMJ Open 2018](https://img.shields.io/badge/Protocol%20%7C%20BMJ%20Open%20%282018%29-10.1136%2Fbmjopen--2017--021039-purple)](https://doi.org/10.1136/bmjopen-2017-021039)
[![Statistical Analysis Plan: Trials 2022](https://img.shields.io/badge/SAP%20%7C%20Trials%20%282022%29-10.1186%2Fs13063--021--05962--7-purple)](https://doi.org/10.1186/s13063-021-05962-7)

[![Spin-Off: Therapists JPR 2023](https://img.shields.io/badge/Spin--Off%20%7C%20J%20Pain%20Res%20%282023%29-Therapists%27%20Perspectives-teal)](https://doi.org/10.2147/JPR.S412895)
[![Spin-Off: PME Patients 2025](https://img.shields.io/badge/Spin--Off%20%7C%20Disabil%20Rehabil%20%282025%29-PME%20Patients-teal)](https://doi.org/10.1080/09638288.2024.2413179)
[![Spin-Off: Case Study 2025](https://img.shields.io/badge/Spin--Off%20%7C%20Scand%20J%20Pain%20%282025%29-Home%20PMI%20Case%20Study-teal)](https://doi.org/10.1515/sjpain-2025-0006)
[![Spin-Off: PMI Patients 2026](https://img.shields.io/badge/Spin--Off%20%7C%20Disabil%20Rehabil%20%282026%29-PMI%20Patients-teal)](https://doi.org/10.1080/09638288.2026.2707106)

## Project Hub & Clinical Trial Impact

This repository hosts the MATLAB statistical analysis codebase and pre-imputed workspace for the international, multicenter, double-blind randomized controlled trial **`NCT03112928`**, led and monitored by **[Eva Lendaro](https://evalendaro.github.io/)** across **9 outpatient clinics in 7 countries** (Sweden, Netherlands, Slovenia, Ireland, Germany, Canada, and the United States; 145 patients screened, 81 randomized).

Across 2018–2026, this clinical trial program has generated **7 peer-reviewed publications** spanning trial methodology, pre-specified biostatistics, primary clinical efficacy, clinician and patient qualitative investigations for both treatment arms, and an RCT-to-home translational case study:

| Publication / Resource | Role in the Trial Program | Link / DOI |
| :--- | :--- | :--- |
| **Primary RCT Results (2025)** | *Pain*, 166(3):571–586 — Primary & secondary efficacy outcomes (1st author, Open Access) | [10.1097/j.pain.0000000000003384](https://doi.org/10.1097/j.pain.0000000000003384) · [PMID 39250328](https://pubmed.ncbi.nlm.nih.gov/39250328/) · [PMC11808706](https://pmc.ncbi.nlm.nih.gov/articles/PMC11808706/) |
| **Statistical Analysis Plan (2022)** | *Trials*, 23(1):138 — Pre-specified analysis plan implemented by `code/` (1st author) | [10.1186/s13063-021-05962-7](https://doi.org/10.1186/s13063-021-05962-7) · [PMID 35152915](https://pubmed.ncbi.nlm.nih.gov/35152915/) · [PMC8842736](https://pmc.ncbi.nlm.nih.gov/articles/PMC8842736/) |
| **Study Protocol (2018)** | *BMJ Open*, 8(7):e021039 — Multicenter RCT design, blinding & protocol (1st author) | [10.1136/bmjopen-2017-021039](https://doi.org/10.1136/bmjopen-2017-021039) · [PMID 30012784](https://pubmed.ncbi.nlm.nih.gov/30012784/) · [PMC6082487](https://pmc.ncbi.nlm.nih.gov/articles/PMC6082487/) |
| **Therapists' Perspectives (2023)** | *Journal of Pain Research*, 16:2747–2761 — Qualitative study of trial therapists delivering PME | [10.2147/JPR.S412895](https://doi.org/10.2147/JPR.S412895) · [PMID 37577161](https://pubmed.ncbi.nlm.nih.gov/37577161/) · [PMC10422994](https://pmc.ncbi.nlm.nih.gov/articles/PMC10422994/) |
| **PME Patients' Perspectives (2025)** | *Disability and Rehabilitation*, 47(12):3078–3087 — Qualitative interviews (`n = 21`, PME arm) | [10.1080/09638288.2024.2413179](https://doi.org/10.1080/09638288.2024.2413179) · [PMID 39402791](https://pubmed.ncbi.nlm.nih.gov/39402791/) · [Full-Text PDF](https://research.chalmers.se/publication/543475/file/543475_Fulltext.pdf) |
| **RCT-to-Home Case Study (2025)** | *Scandinavian Journal of Pain*, 25(1) — Mixed-methods case study of first home-based PMI follow-up | [10.1515/sjpain-2025-0006](https://doi.org/10.1515/sjpain-2025-0006) · [PMID 40536824](https://pubmed.ncbi.nlm.nih.gov/40536824/) · [Full-Text PDF](https://research.chalmers.se/publication/547150/file/547150_Fulltext.pdf) |
| **PMI Patients' Perspectives (2026)** | *Disability and Rehabilitation*, 1–12 — Qualitative study of daily functioning (`n = 8`, PMI arm) | [10.1080/09638288.2026.2707106](https://doi.org/10.1080/09638288.2026.2707106) · [PMID 42528474](https://pubmed.ncbi.nlm.nih.gov/42528474/) |
| **Trial Registration** | Pre-registered clinical trial record (2017–2021 data collection) | [ClinicalTrials.gov NCT03112928](https://clinicaltrials.gov/study/NCT03112928) |
| **Archival Code Repository** | Official OSF archive mirrored bit-for-bit here | [osf.io/86cbm](https://osf.io/86cbm/) · [10.17605/OSF.IO/86CBM](https://doi.org/10.17605/OSF.IO/86CBM) |

> **Archival Mirror Note:** This GitHub repository mirrors the official Open Science Framework (OSF) project at [osf.io/86cbm](https://osf.io/86cbm/) (DOI: [10.17605/OSF.IO/86CBM](https://doi.org/10.17605/OSF.IO/86CBM)). All MATLAB scripts and the pre-imputed workspace file are bit-for-bit identical to the OSF archive.

---

## Overview

In this international multicenter, double-blind randomized controlled trial (9 outpatient clinics across 7 countries; `N = 81` randomized, `N = 80` ITT population), we compared **Phantom Motor Execution (PME)** against **Phantom Motor Imagery (PMI)** aided by extended reality (AR/VR) for treating chronic phantom limb pain (PLP). Both therapies led to substantial reductions in PLP (64.5% in PME and 68.2% in PMI, with ~70% of participants experiencing a clinically meaningful pain reduction of >50%), without evidence of superiority of overt execution over motor imagery.

---

## Trial Publications & Project Impact

### Core Clinical Trial Publications

1. **Primary Results Article (*Pain*, 2025)**
   Lendaro, E., Van der Sluis, C. K., Hermansson, L., Bunketorp-Käll, L., Burger, H., Keesom, E., Widehammar, C., Munoz-Novoa, M., McGuire, B. E., O'Reilly, P., Earley, E. J., Iqbal, S., Kristoffersen, M. B., Stockselius, A., Gudmundson, L., Hill, W., Diers, M., Turner, K. L., Weiss, T., & Ortiz-Catalan, M. (2025). Extended reality used in the treatment of phantom limb pain: a multicenter, double-blind, randomized controlled trial. *Pain*, 166(3), 571–586.
   * **DOI:** [10.1097/j.pain.0000000000003384](https://doi.org/10.1097/j.pain.0000000000003384) · **PubMed:** [PMID 39250328](https://pubmed.ncbi.nlm.nih.gov/39250328/) · **Open Access Full Text:** [PMC11808706](https://pmc.ncbi.nlm.nih.gov/articles/PMC11808706/)

2. **Statistical Analysis Plan (*Trials*, 2022)**
   Pre-specified prior to unblinding and directly implemented by the MATLAB pipeline in `code/` (confirmatory hierarchical testing, stochastic imputation, sensitivity analyses, ANCOVA, and subgroups):
   Lendaro, E., Earley, E. J., & Ortiz-Catalan, M. (2022). Statistical analysis plan for an international, double-blind, randomized controlled clinical trial on the use of phantom motor execution as a treatment for phantom limb pain. *Trials*, 23(1), 138.
   * **DOI:** [10.1186/s13063-021-05962-7](https://doi.org/10.1186/s13063-021-05962-7) · **PubMed:** [PMID 35152915](https://pubmed.ncbi.nlm.nih.gov/35152915/) · **Open Access Full Text:** [PMC8842736](https://pmc.ncbi.nlm.nih.gov/articles/PMC8842736/)

3. **Study Protocol (*BMJ Open*, 2018)**
   Defines the multicenter, double-blind trial design, eligibility criteria, PME/PMI intervention procedures, randomization, and outcome schedule:
   Lendaro, E., Hermansson, L., Burger, H., Van der Sluis, C. K., McGuire, B. E., Pilch, M., Bunketorp-Käll, L., Kulbacka-Ortiz, K., Rignér, I., Stockselius, A., Gudmundson, L., Widehammar, C., Hill, W., Geers, S., & Ortiz-Catalan, M. (2018). Phantom motor execution as a treatment for phantom limb pain: protocol of an international, double-blind, randomised controlled clinical trial. *BMJ Open*, 8(7), e021039.
   * **DOI:** [10.1136/bmjopen-2017-021039](https://doi.org/10.1136/bmjopen-2017-021039) · **PubMed:** [PMID 30012784](https://pubmed.ncbi.nlm.nih.gov/30012784/) · **Open Access Full Text:** [PMC6082487](https://pmc.ncbi.nlm.nih.gov/articles/PMC6082487/)

### Companion & Spin-Off Studies from This Clinical Trial

4. **Therapists' Perspectives on PME Therapy (*Journal of Pain Research*, 2023)**
   Qualitative investigation of clinicians delivering the XR-based PME intervention across participating sites, examining therapeutic alliance, usability, and clinical facilitators/barriers:
   Pilch, M., van Rietschoten, T., Ortiz-Catalan, M., Lendaro, E., van der Sluis, C. K., & Hermansson, L. (2023). Interplay Between Innovation and Intersubjectivity: Therapists Perceptions of Phantom Motor Execution Therapy and Its Effect on Phantom Limb Pain. *Journal of Pain Research*, 16, 2747–2761.
   * **DOI:** [10.2147/JPR.S412895](https://doi.org/10.2147/JPR.S412895) · **PubMed:** [PMID 37577161](https://pubmed.ncbi.nlm.nih.gov/37577161/) · **Open Access Full Text:** [PMC10422994](https://pmc.ncbi.nlm.nih.gov/articles/PMC10422994/)

5. **PME Participants' Perspectives (*Disability and Rehabilitation*, 2025)**
   Framework-based qualitative study of 21 Swedish and Dutch RCT participants one month after completing PME, highlighting regained phantom limb control, self-agency, and improved quality of life:
   Keesom, E., Lidström-Holmqvist, K., Ortiz-Catalan, M., Pilch, M., Lendaro, E., Hermansson, L., & van der Sluis, C. K. (2025). Reducing phantom limb pain using phantom motor execution enabled by augmented and virtual reality: participants' perspectives on an innovative treatment. *Disability and Rehabilitation*, 47(12), 3078–3087.
   * **DOI:** [10.1080/09638288.2024.2413179](https://doi.org/10.1080/09638288.2024.2413179) · **PubMed:** [PMID 39402791](https://pubmed.ncbi.nlm.nih.gov/39402791/) · **Open Full Text:** [Chalmers PDF](https://research.chalmers.se/publication/543475/file/543475_Fulltext.pdf)

6. **Mixed-Methods RCT-to-Home PMI Case Study (*Scandinavian Journal of Pain*, 2025)**
   Longitudinal quantitative and qualitative case study of an RCT participant with severe intractable PLP who transitioned to the first self-administered home-based PMI program, achieving complete pain relief and discontinuation of euthanasia plans:
   Munoz-Novoa, M., van Veldhoven, J. E. W. F., Postema, S. G., Kristoffersen, M. B., Keesom, E., Lendaro, E., Lidstrom-Holmqvist, K., Ortiz-Catalan, M., & van der Sluis, C. K. (2025). Regaining the intention to live after relief of intractable phantom limb pain: A case study. *Scandinavian Journal of Pain*, 25(1).
   * **DOI:** [10.1515/sjpain-2025-0006](https://doi.org/10.1515/sjpain-2025-0006) · **PubMed:** [PMID 40536824](https://pubmed.ncbi.nlm.nih.gov/40536824/) · **Open Full Text:** [Chalmers PDF](https://research.chalmers.se/publication/547150/file/547150_Fulltext.pdf)

7. **PMI Participants' Perspectives & Daily Functioning (*Disability and Rehabilitation*, 2026)**
   Qualitative study of Dutch RCT participants undergoing XR-guided PMI, examining phantom limb control, cognitive effort, pain relief, mood, sleep, and daily participation:
   van Veldhoven, J. E. W. F., Keesom, E. M., Munoz-Novoa, M., Kristoffersen, M. B., Lendaro, E., Lidstrom Holmqvist, K., Ortiz-Catalan, M., van der Sluis, C. K., & Postema, S. G. (2026). Experiences of individuals who underwent Phantom Motor Imagery treatment to decrease phantom limb pain and the consequences on their daily functioning. *Disability and Rehabilitation*, 1–12.
   * **DOI:** [10.1080/09638288.2026.2707106](https://doi.org/10.1080/09638288.2026.2707106) · **PubMed:** [PMID 42528474](https://pubmed.ncbi.nlm.nih.gov/42528474/)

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

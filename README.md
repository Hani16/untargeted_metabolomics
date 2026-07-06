# Untargeted LC-MS Metabolomics Workflow

A collection of Standard Operating Procedures (SOPs), R scripts, and R Markdown workflows for reproducible processing of untargeted LC-MS metabolomics data using **Asari**. The repository covers the complete workflow from raw mass spectrometry data through feature detection, annotation, statistical analysis, and functional pathway enrichment.

---

# Workflow Overview

```text
RAW Files
    │
    ▼
RAW → mzML Conversion
    │
    ▼
Project Setup
(Batch Files • Map Files • File Organization)
    │
    ▼
Asari Feature Detection
(Each LC-MS Mode)
    │
    ▼
Feature Tables
    │
    ▼
Median Summarization (Optional)
    │
    ▼
Batch Correction (Optional)
    │
    ▼
Level-1 & Level-2 Annotation
    │
    ▼
Annotation Cleaning
    │
    ▼
Final Feature List
        │
        ├── Feature-Level Statistical Analysis
        │
        ▼
Final Compound List
        │
        ├── Compound-Level Statistical Analysis
        │
        ▼
MetaboAnalyst Functional Analysis
        │
        ▼
Pathway Enrichment Visualization
```

---

# Repository Structure

```text
untargeted-lcms-metabolomics-workflow/

├── README.md
├── .gitignore
│
├── SOPs/
│   ├── SOP_01_Asari_Workflow.docx
│   ├── SOP_02_Processed_Data_Cleaning.docx
│   └── SOP_03_Annotation_Cleaning.docx
│
├── Codes/
│
│   ├── Asari-Scripts/
│   │
│   │   ├── Project/
│   │   │   ├── batch_file.R
│   │   │   ├── batch_file_single_batch.R
│   │   │   ├── segregate_files.R
│   │   │   └── check_order.R
│   │   │
│   │   └── EachMode/
│   │       ├── Run_Asari.sh
│   │       ├── peakpicking_settings.yaml
│   │       ├── Level1_Annotation.R
│   │       └── Level2_Annotation.R
│   │
│   ├── RScripts/
│   │   ├── MedSum.R
│   │   │
│   │   ├── Batch_Correction/
│   │   │   ├── Combat_LCMS.R
│   │   │   └── WaveICA_LCMS.R
│   │   │
│   │   ├── Quality_Control/
│   │   │   └── QC_Report_Asari_Features.R
│   │   │
│   │   └── File_Organization/
│   │       ├── File_Segregation_2Modes.R
│   │       └── File_Segregation_4Modes.R
│   │
│   └── Downstream/
│       ├── FeatureLevel_Analysis.Rmd
│       ├── CompoundLevel_Analysis.Rmd
│       └── Enrichment_Pathway_Plotting.Rmd
│
└── Images/
```

---

# Pipeline Description

## 1. Asari Workflow

The Asari workflow performs feature detection from vendor RAW files.

### Project Setup

Run once per project.

* Convert RAW files to mzML
* Generate batch files and map files
* Organize files according to acquisition mode
* Verify sample ordering

### Mode Processing

Run independently for each LC-MS acquisition mode.

* Configure Asari parameters
* Run Asari
* Generate Level-1 annotations
* Generate Level-2 annotations

Documentation:

* **SOP_01_Asari_Workflow.docx**

---

## 2. Processed Data Cleaning

Processed feature tables can optionally undergo additional preprocessing before annotation and downstream analysis.

Available workflows include:

* Median summarization of technical replicates
* ComBat batch correction
* WaveICA batch correction
* Quality control report generation
* File organization utilities

Documentation:

* **SOP_02_Processed_Data_Cleaning.docx**

---

## 3. Annotation Cleaning

Annotation tables are generated and cleaned to remove duplicate compound assignments.

Duplicates are prioritized using the following order:

1. Highest Detection Counts
2. Lowest PPM Error
3. Highest Signal-to-Noise Ratio (SNR)
4. Lowest Retention Time

Cleaning is performed:

* Within each LC-MS mode
* Across all acquisition modes

Removed annotations are retained separately for traceability.

Documentation:

* **SOP_03_Annotation_Cleaning.docx**

---

## 4. Downstream Statistical Analysis

Downstream statistical analyses are performed using the cleaned feature and compound tables.

### Feature-Level Analysis

Input:

* Final Feature List

Analyses include:

* Principal Component Analysis (PCA)
* Heatmaps
* Volcano plots
* ANOVA
* Publication-ready figures

---

### Compound-Level Analysis

Input:

* Compound List

Analyses include:

* Principal Component Analysis (PCA)
* Heatmaps
* Volcano plots
* ANOVA
* Publication-ready figures

---

## 5. Functional Pathway Analysis

Functional enrichment is performed using **MetaboAnalyst**.

Workflow:

1. Upload the final compound list to MetaboAnalyst.
2. Perform Functional Analysis for each comparison or study group.
3. Download the enrichment results.
4. Generate pathway enrichment figures using `Enrichment_Pathway_Plotting.Rmd`.

---

# Software Requirements

* R (recommended ≥ 4.2)
* RStudio
* ProteoWizard (MSConvert)
* Asari
* Ubuntu/Linux environment (for Asari)
* MetaboAnalyst

---

# Repository Contents

This repository includes:

* Standard Operating Procedures (SOPs)
* Asari processing workflows
* R scripts for preprocessing and quality control
* Batch correction workflows
* Annotation workflows
* Statistical analysis workflows
* Functional pathway enrichment workflows

---

# Data Availability

To protect research integrity and confidentiality, this repository does **not** include:

* Vendor RAW files
* mzML files
* Feature tables
* Client or collaborator datasets
* Clinical metadata
* Internal compound libraries
* Project-specific results

Only the workflows, scripts, and documentation required to reproduce the analysis pipeline are included.

---

# Repository Usage

This repository documents workflows and analysis pipelines developed for untargeted LC-MS metabolomics data processing.

The materials are provided for reference and educational purposes. Users are welcome to explore the workflow and adapt concepts to their own analyses while respecting applicable intellectual property and attribution requirements.

All source code, documentation, and workflows remain the intellectual work of the repository author unless otherwise stated.

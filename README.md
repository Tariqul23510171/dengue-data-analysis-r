# Dengue Phenomenon in Bangladesh — Dhaka Region

An R-based data-analysis project examining a dengue survey dataset from the Dhaka region of Bangladesh. The project focuses on data inspection, preprocessing, descriptive statistics, class distribution, and preparation of reproducible training and test subsets. It does not implement or evaluate a machine-learning model.

## Course context

| Item | Details |
| --- | --- |
| Course | Introduction to Data Science |
| Institution | American International University-Bangladesh (AIUB) |
| Assessment | Midterm project, Group 3 |
| Original title | *Dengue Phenomenon in Bangladesh- Dhaka Region* |
| Language | R |

## Project motivation

Survey data commonly contains incomplete, inconsistent, duplicated, or extreme observations. This project demonstrates a structured preprocessing and statistical-analysis workflow for a dengue dataset containing demographic, diagnostic, housing, and geographic attributes from the Dhaka region.

The work prepares cleaned analytical data and demonstrates a reproducible 70/30 train/test split for possible future modelling. No predictive model is claimed in this repository.

## My role

**Project Leader and First Author.** This was a group project; I was not the sole author.

Role: Project Leader and First Author in a group project; contributed across the complete workflow, implementation, analysis, verification, interpretation, and documentation.

My responsibilities included project coordination, data preprocessing, R implementation, statistical analysis, output verification, interpretation, report preparation, and final project verification.

## Dataset

The authoritative dataset is [`data/dengue_survey_data.csv`](data/dengue_survey_data.csv). It contains 1,004 records and the following fields:

| Field | Description in the project report |
| --- | --- |
| `Gender` | Recorded gender category |
| `Age` | Participant age |
| `NS1` | Binary NS1 diagnostic result |
| `IgG` | Binary IgG diagnostic result |
| `IgM` | Binary IgM diagnostic result |
| `Area` | Survey area |
| `AreaType` | Developed or undeveloped area classification |
| `HouseType` | Housing category |
| `District` | District information |
| `Outcome` | Binary dengue diagnosis outcome |

The original report describes the data as survey data collected in the Dhaka region. The repository preserves the dataset supplied with the course project.

## Analysis workflow

### 1. Loading and inspection

- Load the CSV with blank strings and `NA` treated as missing values.
- Inspect dimensions, variables, and records.
- Use `is.na()` and `colSums(is.na(...))` to identify missingness.
- Inspect row positions with missing `Area` and `HouseType` values.
- Visualize missing-data patterns with `VIM::aggr()`.

### 2. Cleaning and invalid-value handling

- Retain records with non-missing `Area` and `HouseType` fields.
- Detect unexpected gender labels.
- Correct gender categories using the rule implemented in the original code.
- Detect duplicate records with `duplicated()` and remove them with `dplyr::distinct()`.
- Demonstrate conditional filtering for ages 20–50 and for developed areas.

### 3. Outlier analysis and imputation

- Calculate the first and third age quartiles.
- Apply the standard 1.5 × IQR rule to identify age outliers.
- Replace detected age outliers with missing values in an analytical field.
- Construct alternative age variables using mean, median, and mode imputation.

All three imputation approaches are retained because they were part of the submitted analysis; the code does not claim that they are interchangeable.

### 4. Encoding and scaling

- Label-encode `AreaType` as developed = 1 and undeveloped = 2.
- Apply min-max normalization to the mean-imputed age variable.

### 5. Class distribution and splitting

- Inspect dengue outcome counts with `table()`.
- Separate majority and minority outcome classes.
- Upsample the minority class with replacement to demonstrate class balancing.
- Use `set.seed(123)` and randomly split the deduplicated data into approximately 70% training and 30% testing subsets.

### 6. Descriptive and group-wise statistics

The script calculates or demonstrates:

- Mean and median
- Standard deviation and variance
- Interquartile range (IQR) and range
- Outcome-group comparisons for age, NS1, IgM, and IgG
- Mean-age comparison between developed and undeveloped areas
- NS1 variability comparison by area type

These are exploratory and preprocessing analyses; they should not be interpreted as clinical conclusions.

## Technologies and dependencies

- R and base R statistics
- [`dplyr`](https://dplyr.tidyverse.org/) for filtering, grouping, summarization, deduplication, and sampling
- [`VIM`](https://cran.r-project.org/package=VIM) for missing-data visualization

Package installation is separated from the analytical script:

```powershell
Rscript setup/install_packages.R
```

## Running the project

Run commands from the repository root so the relative data path resolves correctly:

```powershell
Rscript setup/install_packages.R
Rscript src/dengue_analysis.R
```

The analysis prints intermediate tables and summaries and opens the VIM visualization in the active R graphics device. The original script is intentionally exploratory and displays several intermediate data frames.

## Repository structure

```text
dengue-data-analysis-r/
├── README.md
├── .gitignore
├── data/
│   └── dengue_survey_data.csv
├── src/
│   └── dengue_analysis.R
├── setup/
│   └── install_packages.R
├── report/
│   └── dengue_phenomenon_bangladesh_dhaka_region.docx
├── results/
│   └── figures/
│       └── README.md
└── source_material/
    └── README.md
```

The cleaned runnable files are in `data/`, `src/`, and `setup/`. The unmodified report is in `report/`. The Phase 3 originals remain in the local `source_material/` archive and are intentionally excluded from Git to avoid publishing duplicate files and machine-specific paths.

## Report

The submitted group report is preserved without changes at [`report/dengue_phenomenon_bangladesh_dhaka_region.docx`](report/dengue_phenomenon_bangladesh_dhaka_region.docx).

## Authors and acknowledgment

The author list is preserved from the original report:

1. MD. TARIQUL ISLAM SESIR — Project Leader and First Author
2. Protik Biswas
3. Kanij Fatema Borsa
4. Emon Biswas

The original report identifies Tohedul Islam as the project supervisor.

This repository presents academic group work completed for the Introduction to Data Science course at AIUB. The report remains the authoritative record of the submitted project.

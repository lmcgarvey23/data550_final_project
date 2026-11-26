# DATA550 Final Project

# Heart Disease and Patient Characteristics

## The Data / Project Overview
This project describes patients in the UCI Heart Disease (Cleveland) dataset and examines how selected health characteristics (age, cholesterol, resting blood pressure, and maximum heart rate) differ between patients with and without heart disease. It uses descriptive statistics and visualizations to explore the data.

The data come from the Heart Disease dataset available through the UCI Machine Learning Repository. The dataset contains information on 303 patients, including age, sex, chest pain type, resting blood pressure, cholesterol, maximum heart rate, and heart disease status.

## Objectives
The objectives of this analysis are to:
1. Load and inspect the Heart Disease dataset.
2. Describe the characteristics of patients with and without heart disease.
3. Compare selected health characteristics between the two groups.
4. Visualize differences in age by heart disease status.

## Repository Contents

- `data/processed.cleveland.data`: UCI Heart Disease (Cleveland) dataset
- `code/01_clean_data.R`: Loads and prepares the data
- `code/02_make_table.R`: Creates the formatted table (Table 1)
- `code/03_make_figure.R`: Creates the figure (Figure 1)
- `report/final_report.Rmd`: R Markdown report
- `Makefile`: Builds the final report
- `output/`: Generated tables and figures (created by `make`)

## Generating the Report

1. Download or clone this repository.
2. Open the project directory in RStudio.
3. Install the required R packages:
  
  ```r
install.packages(c("dplyr", "ggplot2", "knitr", "rmarkdown"))
```

4. Run `make report` in the Terminal from the project directory.

The final output is `report/final_report.html`.

To delete all generated files, run `make clean`.

Note: knitting `report/final_report.Rmd` directly in RStudio will only work after `make report` has been run at least once, because the report loads tables and figures created by the scripts in `code/`.

## Table and Figure

**Table 1:** Created using `code/02_make_table.R`. It displays the number of patients and the mean age, cholesterol, resting blood pressure, and maximum heart rate by heart disease status.

**Figure 1:** Created using `code/03_make_figure.R`. It compares the distribution of age between patients with and without heart disease using a boxplot.


## Data Source

UCI Machine Learning Repository, Heart Disease dataset:
  https://archive.ics.uci.edu/dataset/45/heart+disease

The data file has 303 rows and 14 comma-separated columns with no header (`age`, `sex`, `cp`, `trestbps`, `chol`, `fbs`, `restecg`, `thalach`, `exang`, `oldpeak`, `slope`, `ca`, `thal`, `num`). Missing values in `ca` and `thal` are coded as `?`.
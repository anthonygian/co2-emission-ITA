# France CO2 Emissions Analysis (1990-2024)

**Country:** France (FRA)  
**Indicator:** CO2 emissions per capita, tonnes per person  
**Period:** 1990-2024  
**Source:** Our World in Data / Global Carbon Budget

## Overview
This project describes the annual trend in France's CO2 emissions per capita from 1990 through 2024. It includes the annual data, year-to-year percentage changes, summary statistics, a written interpretation, and an R script for reproducing the analysis and plots.

## Main findings
- 35 annual observations.
- 1990: 6.94 tonnes per person.
- 2024: 3.93 tonnes per person.
- Mean: 5.981 tonnes per person.
- Standard deviation: 1.009 tonnes per person.
- Maximum: 7.33 (1991); minimum: 3.93 (2024).
- Change from 1990 to 2024: approximately -43.4%.

## Repository contents
- `data/france_co2_per_capita_1990_2024.csv`: annual per-capita observations and percentage changes.
- `data/france_summary_statistics.csv`: descriptive statistics.
- `data/data_notes.txt`: notes about the data's scope.
- `scripts/analyze_co2.R`: R script to download the OWID dataset and generate analysis outputs.
- `report/analysis_summary.md`: written report.
- `figures/README.md` and `results/README.md`: instructions for generating outputs.

## Scope and limitations
The supplied 1990-2024 series is per-capita CO2, not total national emissions. It represents territorial fossil-fuel and industry CO2 and excludes land-use change. It is not total greenhouse-gas emissions or a consumption-based footprint. Historical estimates may be revised. Percentage changes describe movement between years and do not prove causation.

## Reproduce the analysis
Run `scripts/analyze_co2.R` in RStudio with internet access. The script downloads the current OWID CO2 dataset and generates figures and results. Current source data may differ from the fixed annual series included here if OWID revises historical values.

## References
- Our World in Data, [CO2 and Greenhouse Gas Emissions](https://ourworldindata.org/co2-and-greenhouse-gas-emissions).
- Our World in Data, [France CO2 profile](https://ourworldindata.org/profile/co2/france).
- OWID CO2 dataset: https://github.com/owid/co2-data

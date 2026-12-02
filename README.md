# France CO₂ Emissions Analysis (1990–2024)

**Country:** France  
**ISO-3 code:** FRA  
**Indicator:** Territorial CO₂ emissions per capita (tonnes per person)  
**Study period:** 1990–2024  
**Data source:** Our World in Data (OWID), based on the Global Carbon Project's Global Carbon Budget

## Overview

This project describes the annual trend in France's CO₂ emissions per capita from 1990 through 2024. It includes the annual observations, year-to-year percentage changes, descriptive statistics, an interpretation, and an R script for reproducing a related analysis.

## Main findings

- **35** annual observations.
- **1990:** 6.94 tonnes of CO₂ per person.
- **2024:** 3.93 tonnes of CO₂ per person.
- **Mean:** 5.981 tonnes per person.
- **Standard deviation:** 1.009 tonnes per person.
- **Maximum:** 7.33 tonnes per person (1991).
- **Minimum:** 3.93 tonnes per person (2024).
- **Change from 1990 to 2024:** approximately **−43.4%**.

## Repository contents

- `data/france_co2_per_capita_1990_2024.csv` — annual per-capita observations and percentage changes.
- `data/france_summary_statistics.csv` — descriptive statistics.
- `data/data_notes.txt` — data scope notes.
- `report/analysis_summary.md` — written analysis, results, and limitations.
- `scripts/analyze_co2.R` — R script for downloading OWID data and generating additional outputs.
- `figures/` — figure files and notes.

## Scope and limitations

The 1990–2024 series in this repository is **CO₂ emissions per capita**, not total national emissions. It represents territorial fossil-fuel and industry CO₂ and excludes land-use change. It is not total greenhouse-gas emissions or a consumption-based carbon footprint. Historical estimates may be revised. Percentage changes describe movement between years and do not prove causation.

## Reproduce the analysis

Run `scripts/analyze_co2.R` in RStudio with internet access. The script downloads the current OWID CO₂ dataset and generates figures and results. Current source data may differ from the fixed annual per-capita series included here if OWID revises historical values.

## References

- Our World in Data, [CO₂ and Greenhouse Gas Emissions](https://ourworldindata.org/co2-and-greenhouse-gas-emissions).
- Our World in Data, [France CO₂ profile](https://ourworldindata.org/profile/co2/france).
- Our World in Data, [CO₂ dataset on GitHub](https://github.com/owid/co2-data).

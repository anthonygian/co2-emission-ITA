# France CO2 Emissions Analysis (1990-2024)

**Country:** France  
**Country code:** FRA  
**Study period:** 1990-2024  
**Indicator:** CO2 emissions per capita  
**Data source:** Our World in Data (OWID), based on the Global Carbon Project

## Introduction
This project examines changes in France's carbon dioxide emissions per capita from 1990 to 2024. It presents the annual trend, year-to-year percentage changes, descriptive statistics, and an interpretation of the results.

The indicator is expressed in tonnes of CO2 per person. It represents territorial emissions from fossil fuels and industry, excluding land-use change. It is not the same as total greenhouse-gas emissions or a consumption-based carbon footprint.

## Data and methodology
The annual observations were arranged chronologically. Descriptive statistics were calculated, and year-to-year percentage change was calculated as:

`[(Current year value - Previous year value) / Previous year value] x 100`

## Results
The series contains 35 annual observations. France's CO2 emissions per capita declined from approximately **6.94 tonnes per person in 1990** to **3.93 tonnes per person in 2024**.

See the `data/` folder for annual observations and summary statistics.

## Figures
### CO2 emissions per capita
![France CO2 emissions per capita](figures/france_co2_per_capita.png)

### Annual percentage change
![Annual percentage change](figures/france_annual_percentage_change.png)

## Discussion
The series shows a long-term decline in France's CO2 emissions per capita. The value decreased from 6.94 tonnes per person in 1990 to 3.93 tonnes per person in 2024, a reduction of approximately 43.4%. The highest value in the supplied annual series was 7.33 tonnes per person in 1991, while the lowest was 3.93 tonnes per person in 2024.

The trend was not perfectly steady; some years recorded increases compared with the previous year. These observations describe changes over time but do not establish their causes. Additional evidence would be needed to assess the influence of energy production, transport, industrial activity, and economic conditions.

## Conclusion
France's CO2 emissions per capita generally decreased between 1990 and 2024. The reduction over the study period indicates a substantial long-term decline in average territorial CO2 emissions per person, although annual fluctuations show that progress was not uniform.

## Limitations
- The analysis focuses on CO2 emissions per capita, not all greenhouse gases.
- Per-capita values are national averages and do not show differences among individuals or sectors.
- Historical estimates may be revised when the source dataset is updated.
- Year-to-year percentage changes are descriptive and do not prove why emissions changed.
- The per-capita series should not be confused with total national emissions.

## Project files
- `France_CO2_Emissions_Analysis.pdf` - report with figures, statistics, discussion, conclusion, and limitations.
- `data/france_co2_per_capita_1990_2024.csv` - annual per-capita values and percentage changes.
- `data/france_summary_statistics.csv` - descriptive statistics.
- `data/data_notes.txt` - notes about the data and its scope.
- `figures/` - PNG graphs.

## References
- Our World in Data. [CO2 and Greenhouse Gas Emissions](https://ourworldindata.org/co2-and-greenhouse-gas-emissions).
- Our World in Data. [CO2 emissions profile: France](https://ourworldindata.org/profile/co2/france).
- Our World in Data. [CO2 dataset on GitHub](https://github.com/owid/co2-data).

---
*Prepared as a country-level CO2 emissions analysis for France.*

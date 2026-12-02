# France CO2 Emissions Analysis
# Run from the repository root in RStudio.

packages <- c("ggplot2")
missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing)
library(ggplot2)

for (d in c("data", "figures", "results")) dir.create(d, showWarnings = FALSE, recursive = TRUE)

source_url <- "https://raw.githubusercontent.com/owid/co2-data/master/owid-co2-data.csv"
download.file(source_url, "data/owid-co2-data.csv", mode = "wb")
owid <- read.csv("data/owid-co2-data.csv", check.names = FALSE)
france <- subset(owid, iso_code == "FRA" & year >= 1990 & year <= 2024)
required <- c("year", "country", "iso_code", "population", "co2", "co2_per_capita")
missing_columns <- setdiff(required, names(france))
if (length(missing_columns)) stop(paste("Missing columns:", paste(missing_columns, collapse = ", ")))
france <- france[, required]
france <- france[order(france$year), ]
names(france) <- c("year", "country", "iso_code", "population", "co2_million_tonnes", "co2_tonnes_per_capita")
france <- france[!is.na(france$co2_million_tonnes) & !is.na(france$co2_tonnes_per_capita), ]
if (!nrow(france)) stop("No France observations found for 1990-2024.")

france$annual_change_percent <- c(NA, diff(france$co2_million_tonnes) /
  head(france$co2_million_tonnes, -1) * 100)
write.csv(france, "data/FRA_co2.csv", row.names = FALSE)

summary_table <- data.frame(
  variable = c("Annual CO2 emissions (million tonnes)", "CO2 emissions per capita (tonnes/person)"),
  observations = c(sum(!is.na(france$co2_million_tonnes)), sum(!is.na(france$co2_tonnes_per_capita))),
  mean = c(mean(france$co2_million_tonnes, na.rm = TRUE), mean(france$co2_tonnes_per_capita, na.rm = TRUE)),
  standard_deviation = c(sd(france$co2_million_tonnes, na.rm = TRUE), sd(france$co2_tonnes_per_capita, na.rm = TRUE)),
  minimum = c(min(france$co2_million_tonnes, na.rm = TRUE), min(france$co2_tonnes_per_capita, na.rm = TRUE)),
  maximum = c(max(france$co2_million_tonnes, na.rm = TRUE), max(france$co2_tonnes_per_capita, na.rm = TRUE))
)
write.csv(summary_table, "results/FRA_summary.csv", row.names = FALSE)
write.csv(france[, c("year", "co2_million_tonnes", "co2_tonnes_per_capita", "annual_change_percent")],
          "results/FRA_yearly_changes.csv", row.names = FALSE)

p1 <- ggplot(france, aes(year, co2_million_tonnes)) + geom_line() + geom_point() +
  labs(title = "Annual CO2 Emissions in France (1990-2024)", x = "Year", y = "CO2 emissions (million tonnes)") + theme_minimal()
ggsave("figures/FRA_annual_CO2_emissions.png", p1, width = 9, height = 5, dpi = 300)
p2 <- ggplot(france, aes(year, co2_tonnes_per_capita)) + geom_line() + geom_point() +
  labs(title = "CO2 Emissions Per Capita in France (1990-2024)", x = "Year", y = "CO2 emissions (tonnes/person)") + theme_minimal()
ggsave("figures/FRA_CO2_per_capita.png", p2, width = 9, height = 5, dpi = 300)
p3 <- ggplot(france[!is.na(france$annual_change_percent), ], aes(year, annual_change_percent)) +
  geom_hline(yintercept = 0, linetype = "dashed") + geom_col() +
  labs(title = "Annual Percentage Change in France's CO2 Emissions", x = "Year", y = "Change from previous year (%)") + theme_minimal()
ggsave("figures/FRA_annual_percentage_change.png", p3, width = 9, height = 5, dpi = 300)
writeLines(capture.output(sessionInfo()), "results/session_info.txt")
cat("Analysis complete.\n")

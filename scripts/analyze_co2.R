# Italy CO2 emissions analysis (1990-2024)
# Reproduces descriptive statistics and figures from the included OWID-derived CSV.
d <- read.csv("data/italy_co2_per_capita_1990_2024.csv")
x <- d$co2_tonnes_per_capita
print(data.frame(n=length(x), mean=mean(x), sd=sd(x), min=min(x), max=max(x)))
dir.create("figures", showWarnings=FALSE)
png("figures/italy_co2_per_capita_R.png", width=1200, height=700)
plot(d$year,x,type="o",main="Italy: CO2 Emissions Per Capita (1990-2024)",xlab="Year",ylab="Tonnes per person")
dev.off()
png("figures/italy_annual_percentage_change_R.png",width=1200,height=700)
barplot(d$annual_change_percent[-1],names.arg=d$year[-1],las=2,main="Italy: Annual Percentage Change",xlab="Year",ylab="Change (%)")
abline(h=0)
dev.off()

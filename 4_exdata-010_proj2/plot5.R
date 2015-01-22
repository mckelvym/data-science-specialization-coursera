## Question to be answered:
## How have emissions from motor vehicle sources changed from 1999–2008 in
## Baltimore City?

## This first line will likely take a few seconds. Be patient!

## This file contains a data frame with all of the PM2.5 emissions data for 1999,
## 2002, 2005, and 2008. For each year, the table contains number of tons of
## PM2.5 emitted from a specific type of source for the entire year.
## fips: A five-digit number (represented as a string) indicating the U.S. county
## SCC: The name of the source as indicated by a digit string (see source code classification table)
## Pollutant: A string indicating the pollutant
## Emissions: Amount of PM2.5 emitted, in tons
## type: The type of source (point, non-point, on-road, or non-road)
## year: The year of emissions recorded
NEI <- readRDS("summarySCC_PM25.rds")
## This table provides a mapping from the SCC digit strings in the Emissions
## table to the actual name of the PM2.5 source. The sources are categorized in
## a few different ways from more general to more specific and you may choose to
## explore whatever categories you think are most useful. For example, source
## “10100101” is known as “Ext Comb /Electric Gen /Anthracite Coal /Pulverized Coal”.
SCC <- readRDS("Source_Classification_Code.rds")

NEI$SCC <- as.factor(NEI$SCC)
# Extract the SCCs for "onroad" sources. Examining the short name for these sources
# reveals they are all motor vehicles, while non-"onroad" sources are not.
SCCs <- SCC[SCC$Data.Category == "Onroad",1]
# Filter NEI where the SCC code is present in the above vector of SCCs and the
# fips is Baltimore City, MD's county
motorVehicleNEI <- NEI[NEI$SCC %in% SCCs & NEI$fips == "24510",]
#Group all emissions by year and then sum by year.
totalEmissionsByYear <- summarize(group_by(motorVehicleNEI, year),
                                  TotalEmissions = sum(Emissions) )
png(file = "plot5.png", width = 480, height = 480, bg = "transparent")
with(totalEmissionsByYear, plot(TotalEmissions ~ year, type = "l",
                                ylab = "Total Emissions (tons)",
                                xlab = "Year",
                                main = "PM2.5 from Motor Vehicle Sources in Baltimore City, MD 1999-2008"))
dev.off()





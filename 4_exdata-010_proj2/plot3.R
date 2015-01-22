## Question to be answered:
## Of the four types of sources indicated by the type (point, nonpoint, onroad,
## nonroad) variable, which of these four sources have seen decreases in
## emissions from 1999–2008 for Baltimore City? Which have seen increases in
## emissions from 1999–2008? Use the ggplot2 plotting system to make a plot
## answer this question.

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

library(dplyr)
library(ggplot2)
#Select only Baltimore City, MD's county
baltimoreNEI <- NEI[NEI$fips == "24510",]
baltimoreNEI$type <- as.factor(baltimoreNEI$type)
#Group all emissions by year and type, then sum by year and type.
totalEmissionsByYear <- summarize(group_by(baltimoreNEI, year, type),
                                  TotalEmissions = sum(Emissions))
png(file = "plot3.png", width = 640, height = 480, bg = "transparent")
#facets separates out plots by type
img <- qplot(x = year, y = TotalEmissions, data = totalEmissionsByYear,
      facets = . ~ type, xlab = "Year", ylab = "Total Emissions (tons)",
      main = "PM2.5 in Baltimore City, MD from 1999 to 2008 by Source",
      geom = c("point", "smooth"), method = "glm")
print(img)
dev.off()


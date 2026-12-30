# Data Science Specialization (Coursera) Class Projects

## About

Class projects and files for the Johns Hopkins Data Science Specialization on Coursera (The Data Scientist's Toolbox, R Programming, Getting and Cleaning Data, and Exploratory Data Analysis) in the fall of 2014 and the winter of 2015.

## Context

Each course had a repository for the course files and one or more repositories for the course projects. This repository keeps each of these repositories in a folder with its original name. Each commit message starts with the name of its folder.

| Course | Session | Course files | Projects |
|---|---|---|---|
| The Data Scientist's Toolbox | datascitoolbox-008 | [`1_datascitoolbox-008`](1_datascitoolbox-008) | [`1_datascitoolbox-008_proj`](1_datascitoolbox-008_proj) |
| R Programming | rprog-009 | [`2_rprog-009`](2_rprog-009) | [`2_rprog-009_proj`](2_rprog-009_proj) |
| Getting and Cleaning Data | getdata-016 | [`3_getdata-016`](3_getdata-016) | [`3_getdata-016_proj`](3_getdata-016_proj) |
| Exploratory Data Analysis | exdata-010 | [`4_exdata-010`](4_exdata-010) | [`4_exdata-010_proj1`](4_exdata-010_proj1), [`4_exdata-010_proj2`](4_exdata-010_proj2) |

Some project files are also in the course files folder. For example, `2_rprog-009/assn2` and `2_rprog-009_proj` have the same files.

The repository includes the data that the programs use. The steps in [Run the programs](#run-the-programs) also download the data again from the course download site.

## The Data Scientist's Toolbox (datascitoolbox-008)

- `week_2/notes.txt`: notes about Git, GitHub, Markdown and R packages.
- `week_3/notes.txt`: notes about the types of data questions, big data and experimental design.
- `1_datascitoolbox-008_proj`: the course project. It is a GitHub repository with a `README.md` and a Markdown file, `HelloWorld.md`. The folder has a `LICENSE` file with the Apache License 2.0.

`short-refcard.pdf` is the R Reference Card by Tom Short. It is in the public domain.

## R Programming (rprog-009)

- `w1/w1_notes.txt` and `w2/notes.txt`: notes from the lectures. The files `w3/notes.txt` and `w4/notes.txt` are empty.
- `w1/swirl*.txt`: the output of twelve lessons of [swirl](https://swirlstats.com/), an R package that teaches R in the R console. The submission login and password are removed from these files.
- `w1` and `w2` also have small R examples from the lectures.

### Assignment 1: Air pollution

`assn1` has three functions that read the pollution monitor data in `specdata`, one CSV file for each of 332 monitors:

- `pollutantmean(directory, pollutant, id)` calculates the mean of sulfate or nitrate across a list of monitors. It ignores missing values.
- `complete(directory, id)` gives the number of complete cases for each monitor.
- `corr(directory, threshold)` calculates the correlation between sulfate and nitrate for each monitor that has enough complete cases.

Known limitations:

- `corr` includes the monitors that have a number of complete cases equal to `threshold`. The assignment asks only for the monitors that have more complete cases than `threshold`. Thus `summary(corr("specdata", 150))` is not the same as the example in the assignment.
- `corr` always reads the folder `specdata`, and ignores its `directory` argument when it calls `complete`.

### Assignment 2: Caching the inverse of a matrix

`2_rprog-009_proj/cachematrix.R` has two functions:

- `makeCacheMatrix(x)` makes a list that keeps a matrix and its inverse.
- `cacheSolve(x)` calculates the inverse with `solve` and keeps it. When you call it again, it gives the kept inverse and shows the message "Getting cached inverse matrix".

The starter files are from [rdpeng/ProgrammingAssignment2](https://github.com/rdpeng/ProgrammingAssignment2) by Roger D. Peng, with fixes by Gustav Delius. `cache_example.R` is the example from the assignment text.

### Assignment 3: Hospital quality

`assn3` has three functions that read the 30-day mortality rates in `outcome-of-care-measures.csv`:

- `best(state, outcome)` gives the hospital with the lowest rate in a state, for "heart attack", "heart failure" or "pneumonia".
- `rankhospital(state, outcome, num)` gives the hospital at a rank in a state. `num` can also be "best" or "worst".
- `rankall(outcome, num)` gives the hospital at a rank in each state, as a data frame.

Known limitations:

- The data frame from `rankall` has numbers as row names. The example in the assignment has the state codes as row names.
- The functions show the warning "NAs introduced by coercion". Some rates in the data are "Not Available", and the functions change them to `NA`.

The data is from Hospital Compare, a website of the US Department of Health and Human Services. `Hospital_Revised_Flatfiles.pdf` describes the data files, and the PNG files are pages from it.

### Lecture slides

The PDF files in `w1` to `w4` (except `overview.pdf`) are lecture slides by Roger D. Peng. They are from the [DataScienceSpecialization/courses](https://github.com/DataScienceSpecialization/courses) repository, under the Creative Commons Attribution-NonCommercial-ShareAlike license.

## Getting and Cleaning Data (getdata-016)

- `notes.pdf`: notes for the four weeks of lectures and four swirl lessons.
- `installing_r_studio_linux.txt`: a list of Linux packages and steps to install RStudio and R packages on Linux.
- `quiz1` to `quiz4`: the data files for the quizzes.

### Course project

`3_getdata-016_proj/run_analysis.R` reads the [Human Activity Recognition Using Smartphones](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones) data set. The script does these steps:

1. It merges the training data and the test data.
2. It keeps only the measurements for the mean and the standard deviation.
3. It changes the activity numbers to activity names.
4. It calculates the average of each variable for each subject and each activity.
5. It writes the result to `tidy.csv`.

`README.md` describes the script, and `CodeBook.md` describes the variables in `tidy.csv`.

Known limitation: the values that the script calculates with current R can be different from `tidy.csv` in the last digit.

The data set is by Jorge Reyes-Ortiz, Davide Anguita, Alessandro Ghio, Luca Oneto and Xavier Parra (UCI Machine Learning Repository, [doi:10.24432/C54S4K](https://doi.org/10.24432/C54S4K)), under the [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/) license.

### Lecture slides and reference documents

- The PDF files in `wk1` to `wk4` that have numbered names (for example `01_01_obtainingDataMotivation.pdf`) are lecture slides from the [DataScienceSpecialization/courses](https://github.com/DataScienceSpecialization/courses) repository. The contributors of that repository are Brian Caffo, Jeff Leek, Roger Peng, Nick Carchedi and Sean Kross. The slides are under the Creative Commons Attribution-NonCommercial-ShareAlike license.
- `wk2/foreign.pdf`, `wk2/httr.pdf` and `wk2/RMySQL.pdf` are the reference manuals of these R packages. `foreign` is under the GPL (version 2 or later), `httr` is under the MIT license, and `RMySQL` is under the GPL version 2.
- `wk2/rhdf5.pdf` is the guide to the `rhdf5` package by Bernd Fischer, under the Artistic License 2.0.

### Quiz data

- `getdata-data-ss06hid.csv`, `getdata-data-ss06pid.csv` and `getdata-data-PUMSDataDict06.pdf`: 2006 American Community Survey data from the US Census Bureau.
- `getdata-data-DATA.gov_NGAP.xlsx`: a table of natural gas contracts from data.gov.
- `getdata-data-restaurants.xml`: a list of Baltimore restaurants from the City of Baltimore open data website.
- `getdata-wksst8110.for`: weekly sea surface temperature data from the NOAA Climate Prediction Center.
- `getdata-data-GDP.csv` and `getdata-data-EDSTATS_Country.csv`: data from the World Bank, under the Creative Commons Attribution 4.0 license.

## Exploratory Data Analysis (exdata-010)

`ExploratoryDataAnalysisNotes.pdf` has notes for the lectures.

### Project 1: Electric power consumption

`4_exdata-010_proj1` has four scripts. Each script reads the power data for 1 and 2 February 2007 from `household_power_consumption.txt` and writes a PNG file to `figure`:

- `plot1.R`: a histogram of the global active power.
- `plot2.R`: a line plot of the global active power.
- `plot3.R`: line plots of the three energy sub metering values.
- `plot4.R`: four plots: global active power, voltage, energy sub metering and global reactive power.

Known limitation: with current R, the time axis shows dates and times (for example "Feb 01 00:00"). The PNG files in the repository show day names ("Thu", "Fri", "Sat").

The starter files (`README.md`, which has the assignment text) are from [rdpeng/ExData_Plotting1](https://github.com/rdpeng/ExData_Plotting1) by Roger D. Peng. The data set is by Georges Hebrail and Alice Berard (UCI Machine Learning Repository, [doi:10.24432/C58K54](https://doi.org/10.24432/C58K54)), under the [Creative Commons Attribution 4.0](https://creativecommons.org/licenses/by/4.0/) license.

### Project 2: Fine particulate matter (PM2.5) emissions

`4_exdata-010_proj2` has six scripts that read the National Emissions Inventory data from the US Environmental Protection Agency. Each script answers one question with a plot:

- `plot1.R`: the total PM2.5 emissions in the United States from 1999 to 2008.
- `plot2.R`: the total emissions in Baltimore City, Maryland.
- `plot3.R`: the emissions in Baltimore City for each type of source.
- `plot4.R`: the emissions from coal combustion sources in the United States.
- `plot5.R`: the emissions from motor vehicle sources in Baltimore City.
- `plot6.R`: the emissions from motor vehicle sources in Baltimore City and in Los Angeles County, California.

Known limitations:

- `plot4.R`, `plot5.R` and `plot6.R` do not load the `dplyr` and `ggplot2` packages. Run them in the same R session after `plot1.R`, `plot2.R` and `plot3.R`.
- `plot3.R` and `plot6.R` use the `qplot` function. Current versions of `ggplot2` show a warning that `qplot` is deprecated.

### Lecture slides

The numbered PDF files in `4_exdata-010` (for example `01_principles.pdf`) are lecture slides by Roger D. Peng. They are from the [DataScienceSpecialization/courses](https://github.com/DataScienceSpecialization/courses) repository, under the Creative Commons Attribution-NonCommercial-ShareAlike license.

## Run the programs

These steps use macOS. Do all the steps in the same terminal window.

1. Install the latest version of R from [CRAN](https://cran.r-project.org/), or with [Homebrew](https://brew.sh/):

   ```sh
   brew install r
   ```

2. Install the R packages that the programs use:

   ```sh
   Rscript -e 'install.packages(c("reshape2", "dplyr", "ggplot2"), repos = "https://cloud.r-project.org")'
   ```

3. Clone this repository and go to its folder:

   ```sh
   git clone https://github.com/mckelvym/data-science-specialization-coursera.git
   cd data-science-specialization-coursera
   ```

4. R Programming, assignment 1. Download and extract the monitor data, then run the functions:

   ```sh
   cd 2_rprog-009/assn1
   curl -L -o specdata.zip "https://d396qusza40orc.cloudfront.net/rprog%2Fdata%2Fspecdata.zip"
   unzip -o -q specdata.zip
   Rscript -e 'source("pollutantmean.R"); source("complete.R"); source("corr.R"); pollutantmean("specdata", "sulfate", 1:10); complete("specdata", c(2, 4, 8, 10, 12)); head(corr("specdata", 400))'
   cd ../..
   ```

5. R Programming, assignment 2. Calculate an inverse two times. The second time, the function shows "Getting cached inverse matrix":

   ```sh
   cd 2_rprog-009_proj
   Rscript -e 'source("cachematrix.R"); m <- makeCacheMatrix(matrix(c(2, 1, 1, 3), 2)); cacheSolve(m); cacheSolve(m)'
   cd ..
   ```

6. R Programming, assignment 3. Download and extract the hospital data, then run the functions:

   ```sh
   cd 2_rprog-009/assn3
   curl -L -o data.zip "https://d396qusza40orc.cloudfront.net/rprog%2Fdata%2FProgAssignment3-data.zip"
   unzip -o -q data.zip
   Rscript -e 'source("best.R"); source("rankhospital.R"); source("rankall.R"); best("TX", "heart attack"); rankhospital("MD", "heart attack", "worst"); head(rankall("heart attack", 20), 10)'
   cd ../..
   ```

7. Getting and Cleaning Data, course project. Download the data set, then run the script. The script extracts the zip file and writes `tidy.csv`:

   ```sh
   cd 3_getdata-016_proj
   curl -L -o "getdata-projectfiles-UCI HAR Dataset.zip" "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
   Rscript run_analysis.R
   cd ..
   ```

8. Exploratory Data Analysis, project 1. Download and extract the power data, then run the four scripts. They write the PNG files to `figure`:

   ```sh
   cd 4_exdata-010_proj1
   curl -L -o exdata-data-household_power_consumption.zip "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
   unzip -o -q exdata-data-household_power_consumption.zip
   for i in 1 2 3 4; do Rscript plot$i.R; done
   cd ..
   ```

9. Exploratory Data Analysis, project 2. Download and extract the emissions data, then run the six scripts in one R session. They write the PNG files to the same folder:

   ```sh
   cd 4_exdata-010_proj2
   curl -L -o ../4_exdata-010/proj2/exdata-data-NEI_data.zip "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2FNEI_data.zip"
   unzip -o -q ../4_exdata-010/proj2/exdata-data-NEI_data.zip
   Rscript -e 'for (i in 1:6) source(sprintf("plot%d.R", i))'
   cd ..
   ```

The downloaded files are the same as the files in the repository. Steps 7, 8 and 9 replace `tidy.csv` and the PNG files of the projects. To get the original files again, use `git checkout -- .`.

These steps were tested on macOS 26.7 with R 4.6.2, dplyr 1.2.1, reshape2 1.4.5 and ggplot2 4.0.5.

## Files that are not in this repository

These files of the courses are not in this repository:

- The lecture videos and screenshots of the lecture videos.
- Pages from the Coursera website: the syllabi, the weekly overviews, the assignment and project descriptions, and the quiz pages.
- The R code for the quizzes.
- The Coursera submission scripts for assignments 1 and 3 of R Programming.
- Three saved web pages about MySQL, a lecture by Andrew Jaffe, and a post from the course forum.
- A photo from quiz 3 of Getting and Cleaning Data.
- A copy of "Tidy Data" by Hadley Wickham. The paper is in the [Journal of Statistical Software](https://www.jstatsoft.org/article/view/v059i10).

All the programs in this repository run without these files.

\# Worldwide Weather Data Analysis



\## Project Overview

This project processes and cleans weather data collected from 10 international weather stations across 6 countries. The analysis transforms raw daily measurements into a tidy dataset with aggregated statistics by country, station, and month. The result is a clean, analysis-ready dataset suitable for exploratory data analysis, visualization, and statistical modeling.



\## Project Objectives

1\. Merge multiple data sources (stations metadata and daily measurements)

2\. Extract and clean weather measurements

3\. Apply descriptive location and time information

4\. Standardize variable names for consistency

5\. Create aggregated summary statistics by geographic and temporal dimensions



\## Dataset Information

\- \*\*Time Period\*\*: January 1, 2024 to March 31, 2024

\- \*\*Stations\*\*: 10 international airports across 6 countries

\- \*\*Raw Data\*\*: 910 daily observations

\- \*\*Processed Data\*\*: 30 aggregated observations (country-station-month combinations)

\- \*\*Variables\*\*: 10 (identifiers + 7 weather measurements)



\### Locations Included

\- \*\*USA\*\*: New York JFK, Los Angeles International, Chicago Midway, Miami International, Denver International

\- \*\*Canada\*\*: Toronto Pearson

\- \*\*UK\*\*: London Heathrow

\- \*\*France\*\*: Paris Charles de Gaulle

\- \*\*Japan\*\*: Tokyo Narita

\- \*\*Australia\*\*: Sydney Airport



\## Files in Repository

\- \*\*weather\_analysis.R\*\*: Main R script performing all data cleaning and analysis steps

\- \*\*CodeBook.md\*\*: Detailed description of all variables and data transformations

\- \*\*README.md\*\*: This file - project overview and usage instructions

\- \*\*tidy\_weather\_data.csv\*\*: Final output - clean, tidy dataset ready for analysis

\- \*\*Create\_Weather\_Dataset.R\*\*: Script to generate sample weather data (for reproducibility)



\## Prerequisites

\- R (version 3.5 or later)

\- R package: `dplyr` (for data manipulation)



\## Installation

To install required packages, run in RStudio:



```r

install.packages("dplyr")

```



\## How to Use



\### Step 1: Generate Sample Data

If you don't have the raw data files, run the dataset creation script first:



```r

source("Create\_Weather\_Dataset.R")

```



This creates two CSV files:

\- `weather\_stations.csv` - Information about 10 weather stations

\- `weather\_measurements.csv` - Daily weather measurements



\### Step 2: Run the Analysis

Execute the main analysis script:



```r

source("weather\_analysis.R")

```



\### Step 3: Load and Explore Results

After running the analysis, load the tidy dataset:



```r

\# Read the final tidy dataset

weather\_data <- read.csv("tidy\_weather\_data.csv")



\# View the data

head(weather\_data)

tail(weather\_data)



\# Check dimensions

dim(weather\_data)



\# Get summary statistics

summary(weather\_data)



\# View column names

colnames(weather\_data)

```



\## Analysis Workflow



\### Step 1: Merge Data Sources

Combines daily measurements with station metadata using station\_code as the join key.

\- \*\*Input\*\*: 910 measurements × 10 variables + 10 stations × 5 variables

\- \*\*Output\*\*: 910 observations × 14 variables

\- \*\*Purpose\*\*: Add geographic context (station name, country) to each measurement



\### Step 2: Select Relevant Measurements

Keeps only weather variables of interest and removes operational codes.

\- \*\*Input\*\*: 910 observations × 14 variables

\- \*\*Output\*\*: 910 observations × 8 variables

\- \*\*Purpose\*\*: Focus on weather variables for analysis



\### Step 3: Add Descriptive Time Information

Extracts month and year from date field for grouping.

\- \*\*Input\*\*: 910 observations with date column

\- \*\*Output\*\*: 910 observations with year, month, month\_name columns

\- \*\*Purpose\*\*: Enable temporal aggregation



\### Step 4: Standardize Variable Names

Cleans and standardizes all column names.

\- \*\*Input\*\*: Mixed case variable names with spaces

\- \*\*Output\*\*: Lowercase variable names with underscores

\- \*\*Purpose\*\*: Improve code readability and consistency



\### Step 5: Aggregate Data

Groups by country, station, and month; calculates summary statistics.

\- \*\*Input\*\*: 910 daily observations

\- \*\*Output\*\*: 30 aggregated observations (10 stations × 3 months)

\- \*\*Purpose\*\*: Create summary statistics for easier analysis and visualization



\## Output Description



The final `tidy\_weather\_data.csv` contains:



| Column | Description | Example |

|--------|-------------|---------|

| country | Country name | USA |

| station\_name | Airport/station name | New York JFK |

| year | Year | 2024 |

| month\_name | Month name | January |

| mean\_avg\_temp | Average daily temperature (°C) | 15.65 |

| mean\_max\_temp | Average daily maximum (°C) | 20.52 |

| mean\_min\_temp | Average daily minimum (°C) | 10.65 |

| mean\_humidity | Average relative humidity (%) | 66.88 |

| total\_precipitation | Total monthly rainfall (mm) | 73.57 |

| num\_observations | Number of daily observations | 31 |



\## Data Quality

\- ✓ No missing values

\- ✓ All temperature values in Celsius

\- ✓ Humidity expressed as percentages (0-100%)

\- ✓ Precipitation in millimeters (non-negative)

\- ✓ Consistent variable naming

\- ✓ Values rounded to 2 decimal places



\## Example Analysis



Once the tidy data is loaded, you can perform various analyses:



```r

\# Load data

weather\_data <- read.csv("tidy\_weather\_data.csv")



\# Average temperature by country

by(weather\_data$mean\_avg\_temp, weather\_data$country, mean)



\# Total precipitation by country

aggregate(total\_precipitation ~ country, weather\_data, sum)



\# Humidity by month

aggregate(mean\_humidity ~ month\_name, weather\_data, mean)



\# Create visualizations

library(ggplot2)

ggplot(weather\_data, aes(x = month\_name, y = mean\_avg\_temp, color = country)) +

&nbsp; geom\_point() +

&nbsp; facet\_wrap(~country)

```



\## Troubleshooting



\### Issue: File not found errors

\*\*Solution\*\*: Ensure working directory is set correctly

```r

getwd()  # Check current working directory

setwd("path/to/project")  # Set correct path

```



\### Issue: dplyr package not found

\*\*Solution\*\*: Install the package

```r

install.packages("dplyr")

library(dplyr)

```



\### Issue: Data shows strange values or NA

\*\*Solution\*\*: Verify the source CSV files are in the correct format and location

```r

\# Check if files exist

file.exists("weather\_stations.csv")

file.exists("weather\_measurements.csv")



\# Inspect raw data

head(read.csv("weather\_measurements.csv"))

```



\## Author

Data Analysis Project



\## License

This project is provided as-is for educational purposes.



\## Acknowledgments

Weather data simulated from typical international airport weather patterns for demonstration purposes.


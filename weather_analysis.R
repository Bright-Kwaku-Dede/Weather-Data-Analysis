# Weather Data Analysis - STARTER CODE
# Assignment: Clean and tidy worldwide weather data
#
# Follow the steps below and complete the TODO sections

library(dplyr)

# ============================================================================
# STEP 0: Load the data
# ============================================================================
print("Loading weather data...")

# Read the CSV files
stations <- read.csv("weather_stations.csv", stringsAsFactors = FALSE)
measurements <- read.csv("weather_measurements.csv", stringsAsFactors = FALSE)

# Explore the data
print("Stations data:")
head(stations)
print(paste("Dimensions:", nrow(stations), "rows x", ncol(stations), "columns"))

print("Measurements data:")
head(measurements)
print(paste("Dimensions:", nrow(measurements), "rows x", ncol(measurements), "columns"))

# ============================================================================
# STEP 1: Merge the datasets
# ============================================================================
print("\n=== STEP 1: Merging datasets ===")

# TODO: Merge stations and measurements using the station_code column
# HINT: Use left_join() to join stations info to measurements
# The join column is: "station_code"

merged_data <- left_join(measurements, stations, by = "station_code")

print("Merged data dimensions:")
print(paste(nrow(merged_data), "rows x", ncol(merged_data), "columns"))
print(head(merged_data))

# ============================================================================
# STEP 2: Select specific measurements (keep only what we need)
# ============================================================================
print("\n=== STEP 2: Selecting specific measurements ===")

# TODO: Keep only these columns:
# - date
# - station_name
# - country
# - avg_temp_celsius
# - max_temp_celsius
# - min_temp_celsius
# - humidity_percent
# - precipitation_mm
#
# HINT: Use select() function from dplyr
# Example: select(merged_data, column1, column2, column3)

selected_data <- select(merged_data, 
                        date,
                        station_name,
                        country,
                        avg_temp_celsius,
                        max_temp_celsius,
                        min_temp_celsius,
                        humidity_percent,
                        precipitation_mm)

print("After selection:")
print(paste(nrow(selected_data), "rows x", ncol(selected_data), "columns"))
print(colnames(selected_data))
print(head(selected_data))

# ============================================================================
# STEP 3: Add descriptive information
# ============================================================================
print("\n=== STEP 3: Adding descriptive information ===")

# Extract month and year from date
selected_data <- selected_data %>%
  mutate(
    year = as.numeric(format(as.Date(date), "%Y")),
    month = as.numeric(format(as.Date(date), "%m")),
    month_name = month.name[month]
  )

print("Data with month information:")
print(head(selected_data))

# ============================================================================
# STEP 4: Clean variable names
# ============================================================================
print("\n=== STEP 4: Cleaning variable names ===")

# TODO: Clean the variable names by:
# 1. Converting to lowercase (use tolower())
# 2. Replacing underscores and spaces with underscores (use gsub())
# 3. Remove any special characters
#
# HINT: names(selected_data) <- gsub("pattern", "replacement", names(selected_data))

# Convert to lowercase
names(selected_data) <- tolower(names(selected_data))

# Replace spaces with underscores
names(selected_data) <- gsub(" ", "_", names(selected_data))

print("Cleaned variable names:")
print(colnames(selected_data))
print(head(selected_data))

# ============================================================================
# STEP 5: Create summary by Country, Station, and Month
# ============================================================================
print("\n=== STEP 5: Creating summary statistics ===")

# TODO: Group the data and calculate:
# - mean_avg_temp: Average of avg_temp_celsius
# - mean_max_temp: Average of max_temp_celsius
# - mean_min_temp: Average of min_temp_celsius
# - mean_humidity: Average of humidity_percent
# - total_precipitation: Sum of precipitation_mm
# - num_observations: Count of observations
#
# Group by: country, station_name, month_name, year
#
# HINT: Use group_by() and summarise()
# Example:
# summary_data <- data %>%
#   group_by(country, station_name) %>%
#   summarise(
#     mean_temp = mean(avg_temp_celsius),
#     total_precip = sum(precipitation_mm)
#   )

summary_data <- selected_data %>%
  group_by(country, station_name, year, month_name) %>%
  summarise(
    mean_avg_temp = round(mean(avg_temp_celsius), 2),
    mean_max_temp = round(mean(max_temp_celsius), 2),
    mean_min_temp = round(mean(min_temp_celsius), 2),
    mean_humidity = round(mean(humidity_percent), 2),
    total_precipitation = round(sum(precipitation_mm), 2),
    num_observations = n(),
    .groups = "drop"
  )

print("Final summary data:")
print(paste("Dimensions:", nrow(summary_data), "rows x", ncol(summary_data), "columns"))
print(head(summary_data, 10))

# ============================================================================
# SAVE OUTPUT
# ============================================================================
print("\n=== Saving output ===")

# Save the tidy dataset (use CSV format to handle spaces in names)
write.csv(summary_data, "tidy_weather_data.csv", row.names = FALSE)

print("✓ Analysis complete!")
print("✓ Output saved to: tidy_weather_data.txt")
print("")
print("Summary Statistics:")
print(paste("- Total country-station-month combinations:", nrow(summary_data)))
print(paste("- Countries represented:", n_distinct(summary_data$country)))
print(paste("- Stations represented:", n_distinct(summary_data$station_name)))
print(paste("- Months represented:", n_distinct(summary_data$month_name)))
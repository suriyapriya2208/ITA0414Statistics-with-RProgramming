# Smart Agriculture Framework

# Creating sample agricultural dataset
agriculture <- data.frame(
  Farmer = c("Arun", "Priya", "Ravi", "Anu", "Kumar"),
  Soil_Moisture = c(25, 60, 35, 70, 30),
  Temperature = c(35, 28, 32, 26, 36),
  Rainfall = c(10, 25, 15, 30, 8)
)

# Display dataset
print("Agriculture Data:")
print(agriculture)

# Scalability Evaluation
cat("\n--- Scalability Evaluation ---\n")

cat("Total Farmers:", nrow(agriculture), "\n")
cat("Total Columns:", ncol(agriculture), "\n")

# Calculate average values
cat("Average Soil Moisture:",
    mean(agriculture$Soil_Moisture), "\n")

cat("Average Temperature:",
    mean(agriculture$Temperature), "\n")

# Maintainability Evaluation
cat("\n--- Maintainability Evaluation ---\n")

# Check missing values
cat("Missing Values:\n")
print(colSums(is.na(agriculture)))

# Add irrigation recommendation
agriculture$Irrigation <- ifelse(
  agriculture$Soil_Moisture < 40,
  "Required",
  "Not Required"
)

# Add temperature alert
agriculture$Alert <- ifelse(
  agriculture$Temperature > 33,
  "High",
  "Normal"
)

# Display updated dataset
cat("\nUpdated Agriculture Data:\n")
print(agriculture)

# Display summary
cat("\nData Summary:\n")
print(summary(agriculture))
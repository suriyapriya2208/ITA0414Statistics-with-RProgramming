# Smart Agriculture Framework

# Creating farmer data
agriculture <- data.frame(
  Farmer = c("Arun", "Priya", "Ravi", "Anu"),
  Soil_Moisture = c(25, 60, 35, 70),
  Temperature = c(35, 28, 32, 26),
  Rainfall = c(10, 25, 15, 30)
)

# Display dataset
print(agriculture)

# Check data structure
str(agriculture)

# Calculate average values
cat("Average Soil Moisture:",
    mean(agriculture$Soil_Moisture), "\n")

cat("Average Temperature:",
    mean(agriculture$Temperature), "\n")

# Irrigation recommendation
agriculture$Irrigation <- ifelse(
  agriculture$Soil_Moisture < 40,
  "Required",
  "Not Required"
)

# Temperature alert
agriculture$Alert <- ifelse(
  agriculture$Temperature > 33,
  "High Temperature",
  "Normal"
)

# Display final results
cat("\nFinal Agriculture Report:\n")
print(agriculture)

# Testing missing values
print(is.na(agriculture))

# Summary of framework
summary(agriculture)
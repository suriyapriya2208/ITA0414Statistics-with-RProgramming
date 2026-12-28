# Create farm and crop names
farms <- c("Farm_A", "Farm_B", "Farm_C")
crops <- c("Rice", "Wheat", "Maize")

# Create observation data
temperature <- matrix(c(
  30, 32, 31,
  29, 30, 33,
  28, 31, 30
), nrow = 3)

rainfall <- matrix(c(
  120, 100, 110,
  130, 115, 105,
  125, 110, 120
), nrow = 3)

soil_moisture <- matrix(c(
  45, 40, 42,
  50, 46, 44,
  48, 43, 47
), nrow = 3)

# Create a three-dimensional array
farm_array <- array(
  c(temperature, rainfall, soil_moisture),
  dim = c(3, 3, 3),
  dimnames = list(
    Farm = farms,
    Crop = crops,
    Observation = c("Temperature", "Rainfall", "Soil_Moisture")
  )
)

# Display the array
print(farm_array)

# Display array dimensions
print(dim(farm_array))

# Access individual observation
print(farm_array["Farm_A", "Rice", "Temperature"])

# Calculate average observations
print(apply(farm_array, 3, mean))

# Find maximum and minimum values
print(apply(farm_array, 3, max))
print(apply(farm_array, 3, min))
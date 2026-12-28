# Create Farm Class
farm <- list(
  Farm_ID = 101,
  Farmer_Name = "Arun",
  District = "Chennai",
  Land_Area = 2.5
)

class(farm) <- "Farm"

# Create Crop Class
crop <- list(
  Crop_Name = "Rice",
  Season = "Summer",
  Yield_Per_Acre = 1000
)

class(crop) <- "Crop"

# Create Farm Display Method
print.Farm <- function(x) {
  cat("FARM DETAILS\n")
  cat("Farm ID:", x$Farm_ID, "\n")
  cat("Farmer Name:", x$Farmer_Name, "\n")
  cat("District:", x$District, "\n")
  cat("Land Area:", x$Land_Area, "acres\n")
}

# Create Crop Display Method
print.Crop <- function(x) {
  cat("CROP DETAILS\n")
  cat("Crop Name:", x$Crop_Name, "\n")
  cat("Season:", x$Season, "\n")
  cat("Yield Per Acre:", x$Yield_Per_Acre, "kg\n")
}

# Display Farm Object
print(farm)

# Display Crop Object
print(crop)

# Calculate total crop yield
total_yield <- crop$Yield_Per_Acre * farm$Land_Area

cat("Total Crop Yield:", total_yield, "kg\n")

# Display object classes
print(class(farm))
print(class(crop))
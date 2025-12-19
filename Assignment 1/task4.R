# Step 1: Load dataset with correct separator
df <- read.csv("AirQualityUCI.csv", sep = ";", header = TRUE)

# Step 2: Remove empty last column (if present)
df <- df[, colSums(is.na(df)) < nrow(df)]

# Step 3: Convert CO.GT. to numeric
df$CO.GT. <- as.numeric(df$CO.GT.)

# Step 4: Apply equal-width binning into 4 categories
df$CO_bin <- cut(
  df$CO.GT.,
  breaks = 4,
  labels = c("Very Low", "Low", "Medium", "High"),
  include.lowest = TRUE
)

# Step 5: Quick check of distribution
print(table(df$CO_bin))

# Step 6: Save the updated dataset
write.csv(df, "air_quality_binned.csv", row.names = FALSE)


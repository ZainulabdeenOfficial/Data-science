df <- read.csv("ministry_of_health_dataset_cleaned.csv")

df$Age_z <- scale(df$Age)
df$BMI_z <- scale(df$BMI)
df$Cholesterol_z <- scale(df$Cholesterol)

df$BloodPressure_minmax <- (df$BloodPressure - min(df$BloodPressure)) /
  (max(df$BloodPressure) - min(df$BloodPressure))

max_val <- max(abs(df$ExerciseHours), na.rm = TRUE)
j <- nchar(as.character(floor(max_val)))  # number of digits in max value
df$ExerciseHours_decimal <- df$ExerciseHours / (10^j)

write.csv(df, "ministry_of_health_dataset_transformed.csv", row.names = FALSE)
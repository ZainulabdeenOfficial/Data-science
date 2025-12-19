df <- read.csv("Health_Dataset.csv")

df$Age[is.na(df$Age)] <- mean(df$Age, na.rm = TRUE)

df$BMI[is.na(df$BMI)] <- median(df$BMI, na.rm = TRUE)

mode_ex <- as.numeric(names(sort(table(df$ExerciseHours), decreasing=TRUE)[1]))
df$ExerciseHours[is.na(df$ExerciseHours)] <- mode_ex

mode_sleep <- as.numeric(names(sort(table(df$SleepHours), decreasing=TRUE)[1]))
df$SleepHours[is.na(df$SleepHours)] <- mode_sleep

mode_smoker <- names(sort(table(df$Smoker), decreasing=TRUE))[1]
df$Smoker[is.na(df$Smoker)] <- mode_smoker

write.csv(df, "ministry_of_health_dataset_cleaned.csv", row.names = FALSE)

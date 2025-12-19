df <- read.csv("ministry_of_health_dataset_discretized.csv")

table_smoke_hd <- table(df$Smoker, df$HeartDisease)
chisq_test <- chisq.test(table_smoke_hd)
print(table_smoke_hd)
print(chisq_test)

cor_ex_bp <- cor(df$ExerciseHours, df$BloodPressure, use = "complete.obs")
cat("Correlation between ExerciseHours and BloodPressure:", cor_ex_bp, "\n")

plot(df$ExerciseHours, df$BloodPressure,
     xlab = "Exercise Hours", ylab = "Blood Pressure",
     main = "Exercise vs Blood Pressure", col = "blue", pch = 16)

cor_sl_bp <- cor(df$SleepHours, df$BloodPressure, use = "complete.obs")
cat("Correlation between SleepHours and BloodPressure:", cor_sl_bp, "\n")

plot(df$SleepHours, df$BloodPressure,
     xlab = "Sleep Hours", ylab = "Blood Pressure",
     main = "Sleep vs Blood Pressure", col = "darkgreen", pch = 16)

cor_bmi_chol <- cor(df$BMI, df$Cholesterol, use = "complete.obs")
cat("Correlation between BMI and Cholesterol:", cor_bmi_chol, "\n")

plot(df$BMI, df$Cholesterol,
     xlab = "BMI", ylab = "Cholesterol",
     main = "BMI vs Cholesterol", col = "red", pch = 16)
abline(lm(df$Cholesterol ~ df$BMI), col = "black", lwd = 2)

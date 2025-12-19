
df <- read.csv("diabetes.csv")

# Step 4: Apply Z-score normalization
mean_bmi <- mean(df$BMI, na.rm = TRUE)
sd_bmi <- sd(df$BMI, na.rm = TRUE)

df$BMI_zscore <- (df$BMI - mean_bmi) / sd_bmi

# Step 5: Verify
summary(df$BMI_zscore)
mean(df$BMI_zscore)  
sd(df$BMI_zscore)    

write.csv(df, "diabetes_normalized.csv", row.names = FALSE)

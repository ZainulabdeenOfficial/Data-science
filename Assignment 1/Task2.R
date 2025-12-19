df <- read.csv("Titanic-Dataset.csv")

# Step 2: Handle missing values (impute with median)
df$Age[is.na(df$Age)] <- median(df$Age, na.rm = TRUE)

# Step 3: Apply Min-Max normalization
min_age <- min(df$Age)
max_age <- max(df$Age)

df$Age_normalized <- (df$Age - min_age) / (max_age - min_age)

# Step 4: Verify
summary(df$Age_normalized)

# Step 5 (Optional): Save the updated dataset
write.csv(df, "titanic_normalized.csv", row.names = FALSE)

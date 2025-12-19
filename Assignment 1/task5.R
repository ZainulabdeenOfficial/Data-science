df <- read.csv("retail_sales_dataset.csv")

summary(df$Total.Amount)

threshold <- quantile(df$Total.Amount, 0.99, na.rm = TRUE)
print(threshold)

df_clean <- df[df$Total.Amount <= threshold, ]

summary(df_clean$Total.Amount)
nrow(df)
nrow(df_clean) 

write.csv(df_clean, "retail_sales_cleaned.csv", row.names = FALSE)


df <- read.csv("ministry_of_health_dataset_transformed.csv")

df$Age_category <- cut(df$Age,
                       breaks = c(-Inf, 12, 19, 59, Inf),
                       labels = c("Child", "Teen", "Adult", "Senior"))

df$BMI_bin <- cut(df$BMI,
                  breaks = 3,
                  labels = c("Low", "Medium", "High"))

df$SleepHours_bin <- cut(df$SleepHours,
                         breaks = quantile(df$SleepHours, probs = seq(0, 1, 0.25), na.rm = TRUE),
                         include.lowest = TRUE,
                         labels = c("Q1", "Q2", "Q3", "Q4"))

write.csv(df, "ministry_of_health_dataset_discretized.csv", row.names = FALSE)

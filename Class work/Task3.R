df <- read.csv("StudentsPerformance.csv")
head(df)
summary(df)
str(df)
colSums(is.na(df))
# Normalization
min_score <- min(df$math.score)
max_score <- max(df$math.score)
df$math_scored_Normalized <- (df$math.score - min_score) / (max_score - min_score)
summary(df$math_scored_Normalized)

min_reading <- min(df$reading.score)
max_reading <- max(df$reading.score)
df$math_read_Normalized <- (df$reading.score - min_reading) / (max_reading - min_reading)
summary(df$math_read_Normalized)

min_writing <- min(df$writing.score)
max_writing <- max(df$writing.score)
df$write_scored_Normalized <- (df$writing.score - min_writing) / (max_writing - min_writing)
summary(df$write_scored_Normalized)
write.csv(df, "student_normalized_dataset.csv", row.names = FALSE)
df$average_score <- (df$math.score + df$writing.score + df$reading.score) / 3
df$performance_level <- cut(
  df$average_score,
  breaks = c(-Inf, 60, 80, Inf),
  labels = c("Low", "Medium", "High")
)
write.csv(df, "student_performance_normalized.csv", row.names =FALSE)



df <- read.csv("ministry_of_health_dataset_discretized.csv")

mean_chol <- mean(df$Cholesterol, na.rm = TRUE)
sd_chol <- sd(df$Cholesterol, na.rm = TRUE)

within_1sd <- mean(df$Cholesterol > (mean_chol - sd_chol) &
                     df$Cholesterol < (mean_chol + sd_chol), na.rm = TRUE) * 100

within_2sd <- mean(df$Cholesterol > (mean_chol - 2*sd_chol) &
                     df$Cholesterol < (mean_chol + 2*sd_chol), na.rm = TRUE) * 100

within_3sd <- mean(df$Cholesterol > (mean_chol - 3*sd_chol) &
                     df$Cholesterol < (mean_chol + 3*sd_chol), na.rm = TRUE) * 100

cat("Within 1 SD:", within_1sd, "%\n")
cat("Within 2 SD:", within_2sd, "%\n")
cat("Within 3 SD:", within_3sd, "%\n")

hist(df$Cholesterol, probability = TRUE, col = "lightblue",
     main = "Cholesterol Distribution with Normal Curve",
     xlab = "Cholesterol")
curve(dnorm(x, mean = mean_chol, sd = sd_chol), col = "red", lwd = 2, add = TRUE)

mean_age <- mean(df$Age, na.rm = TRUE)
median_age <- median(df$Age, na.rm = TRUE)
mode_age <- as.numeric(names(sort(table(df$Age), decreasing=TRUE)[1]))
sd_age <- sd(df$Age, na.rm = TRUE)

mean_bmi <- mean(df$BMI, na.rm = TRUE)
median_bmi <- median(df$BMI, na.rm = TRUE)
mode_bmi <- as.numeric(names(sort(table(df$BMI), decreasing=TRUE)[1]))
sd_bmi <- sd(df$BMI, na.rm = TRUE)

cat("Age -> Mean:", mean_age, " Median:", median_age, " Mode:", mode_age, " SD:", sd_age, "\n")
cat("BMI -> Mean:", mean_bmi, " Median:", median_bmi, " Mode:", mode_bmi, " SD:", sd_bmi, "\n")

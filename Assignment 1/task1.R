df <- read.csv("house_prices.csv")
names(df)
sum(is.na(df$Price..in.rupees.))
median_value <- median(df$Price..in.rupees., na.rm = TRUE)
print(median_value)

df$Price..in.rupees.[is.na(df$Price..in.rupees.)] <- median_value

sum(is.na(df$Price..in.rupees.))

write.csv(df, "house_price_cleaned.csv", row.names = FALSE)
# Load libraries
library(RMySQL)
library(DBI)
library(dplyr)
library(ggplot2)
library(lubridate)
library(tidyr)
library(caret)

# Establish connection 
con <- dbConnect(
  RMySQL::MySQL(),
  dbname = "ecommerce",
  host = "127.0.0.1",
  port = 3306,
  user = "root",
  password = ""
)

# Fetch tables
customers <- dbGetQuery(con, "SELECT * FROM customers")
products <- dbGetQuery(con, "SELECT * FROM products")
orders <- dbGetQuery(con, "SELECT * FROM orders")
order_items <- dbGetQuery(con, "SELECT * FROM order_items")
payments <- dbGetQuery(con, "SELECT * FROM payments")
visits <- dbGetQuery(con, "SELECT * FROM website_visits")

customers
products
orders
order_items
payments
visits

# Combine Orders with Order_Items and Products
order_details <- orders %>%
  inner_join(order_items, by = "order_id") %>%
  inner_join(products, by = "product_id") %>%
  inner_join(customers, by = "customer_id") %>%
  inner_join(payments, by = "order_id")
order_details

# Convert dates to Date format
order_details$order_date <- as.Date(order_details$order_date)
order_details$order_date

# Data Wrangling
order_details <- orders %>%
  inner_join(order_items, by = "order_id") %>%
  inner_join(products, by = "product_id") %>%
  inner_join(customers, by = "customer_id") %>%
  inner_join(payments, by = "order_id")
order_details

order_details$order_date <- as.Date(order_details$order_date)
order_details$order_date

# Check and Handle Missing Values
colSums(is.na(order_details))

order_details$city[is.na(order_details$city)] <- "Unknown"
order_details$amount_paid[is.na(order_details$amount_paid)] <- mean(order_details$amount_paid, na.rm = TRUE)

order_details

# Remove Outliers
Q1 <- quantile(order_details$total_amount, 0.25, na.rm = TRUE)
Q3 <- quantile(order_details$total_amount, 0.75, na.rm = TRUE)
IQR <- Q3 - Q1
IQR

order_details <- order_details %>%
  filter(total_amount > (Q1 - 1.5 * IQR) & total_amount < (Q3 + 1.5 * IQR))
order_details

# Feature Engineering
order_details <- order_details %>%
  mutate(order_month = month(order_date, label = TRUE),
         order_year = year(order_date),
         age_group = case_when(
           age < 25 ~ "Youth",
           age >= 25 & age <= 45 ~ "Adult",
           TRUE ~ "Senior"
         ))

order_details

# Top Products
top_products <- order_details %>%
  group_by(product_name) %>%
  summarise(total_sales = sum(quantity, na.rm = TRUE)) %>%
  arrange(desc(total_sales)) %>%
  head(10)
top_products

ggplot(top_products, aes(x = reorder(product_name, total_sales), y = total_sales)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  coord_flip() +
  labs(title = "Top 10 Best-Selling Products", x = "Product", y = "Units Sold")

# Sales by Category
sales_by_category <- order_details %>%
  group_by(category) %>%
  summarise(total_revenue = sum(total_amount, na.rm = TRUE))

ggplot(sales_by_category, aes(x = category, y = total_revenue, fill = category)) +
  geom_col() +
  labs(title = "Revenue by Product Category", y = "Revenue") +
  theme_minimal()

# Customer Segments
customer_segments <- order_details %>%
  group_by(age_group, gender) %>%
  summarise(total_spent = sum(total_amount, na.rm = TRUE))

ggplot(customer_segments, aes(x = age_group, y = total_spent, fill = gender)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Customer Spending by Age Group and Gender")

# Daily Sales Trend
sales_trend <- order_details %>%
  group_by(order_date) %>%
  summarise(daily_sales = sum(total_amount, na.rm = TRUE))

ggplot(sales_trend, aes(x = order_date, y = daily_sales)) +
  geom_line(color = "blue") +
  labs(title = "Daily Sales Trend Over Time", x = "Date", y = "Total Sales")

# Add Website Visits + Predict Membership Level
order_details <- orders %>%
  inner_join(order_items, by = "order_id") %>%
  inner_join(products, by = "product_id") %>%
  inner_join(customers, by = "customer_id") %>%
  inner_join(payments, by = "order_id") %>%
  left_join(visits, by = "customer_id")
order_details

# Simple Predictive Model (Decision Tree)
model_data <- order_details %>%
  group_by(customer_id) %>%
  summarise(total_spent = sum(total_amount, na.rm = TRUE),
            visits = n_distinct(visit_id),
            membership = first(membership_level))

model <- train(membership ~ total_spent + visits, data = model_data, method = "rpart")
print(model)


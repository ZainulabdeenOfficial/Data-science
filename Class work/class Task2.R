library(dplyr)

df <- read.csv("train.csv")
df_filtered <- df %>% filter(Age > 25)
df_selected <- df %>% select(Name, Ticket)
df_mutated <- df %>% mutate(Score_Adjusted = Age + 5)
df_summary <- df %>% summarise(Average_Age = mean(Age))
df_clean <- df %>%
  mutate(Name = tolower(Name)) %>% 
  filter(Age > 80) 
library(tidyverse)
install.packages("RMariaDB")
library(RMariaDB)



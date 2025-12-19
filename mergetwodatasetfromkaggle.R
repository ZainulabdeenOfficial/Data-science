data1 <- read.csv("Rawdata.csv")
data2 <- read.csv("file.csv")
nrow(data1)
nrow(data2)
combined <- cbind(data1, data2)
head(combined)
dim(combined)  
write.csv(combined, "D:/Data Sceince/combined.csv", row.names = FALSE)



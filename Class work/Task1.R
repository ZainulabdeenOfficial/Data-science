titanic <- read.csv("train.csv")


barplot(table(titanic$Sex), main="Passengers by Gender")


boxplot(Age ~ Survived, data=titanic, main="Age by Survival", xlab="Survived", ylab="Age")


hist(titanic$Fare, main="Fare Distribution", xlab="Fare", col="lightblue")


tab <- table(titanic$Pclass, titanic$Survived)
barplot(tab, beside=FALSE, col=c("skyblue","orange"),
        legend=TRUE, main="Survival by Passenger Class", xlab="Class")

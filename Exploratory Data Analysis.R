data(mtcars)
head(mtcars)
str(mtcars)
dim(mtcars)
summary(mtcars)
mean(mtcars$mpg)
median(mtcars$mpg)
sd(mtcars$mpg)
var(mtcars$mpg)
range(mtcars$mpg)
sum(is.na(mtcars))
hist(mtcars$mpg,
     main = "Histogram of MPG",
     xlab = "Miles Per Gallon",
     col = "lightblue")
boxplot(mtcars$mpg,
        main = "Boxplot of MPG",
        col = "orange")
barplot(table(mtcars$cyl),
        main = "Cars by Number of Cylinders",
        xlab = "Cylinders",
        ylab = "Count",
        col = "lightgreen")
plot(mtcars$wt, mtcars$mpg,
     main = "Weight vs MPG",
     xlab = "Weight",
     ylab = "MPG",
     col = "blue",
     pch = 19)
cor_matrix <- cor(mtcars)
heatmap(cor_matrix)

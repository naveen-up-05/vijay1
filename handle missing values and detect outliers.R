
data(airquality)

head(airquality)
str(airquality)
summary(airquality)
sum(is.na(airquality))
colSums(is.na(airquality))
removed_rows <- airquality[!complete.cases(airquality), ]
removed_rows
air_no_na <- na.omit(airquality)
air_no_na
mean_ozone <- mean(airquality$Ozone, na.rm = TRUE)
mean_solar <- mean(airquality$Solar.R, na.rm = TRUE)
mean_ozone
mean_solar
airquality$Ozone[is.na(airquality$Ozone)] <- mean_ozone
airquality$Solar.R[is.na(airquality$Solar.R)] <- mean_solar
airquality
boxplot(airquality$Ozone,
        main = "Boxplot of Ozone",
        col = "lightblue")
Q1 <- quantile(airquality$Ozone, 0.25)
Q3 <- quantile(airquality$Ozone, 0.75)
IQR_value <- Q3 - Q1
IQR_value
lower_bound <- Q1 - 1.5 * IQR_value
upper_bound <- Q3 + 1.5 * IQR_value
outliers <- airquality$Ozone[airquality$Ozone < lower_bound | airquality$Ozone > upper_bound]
outliers

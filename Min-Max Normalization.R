data(mtcars)
mtcars
head(mtcars)
summary(mtcars)
min_max_normalize =function(x){
(x-min(x))/(max(x)-min(x))
}
mtcars_norm = as.data.frame(lapply(mtcars,min_max_normalize))

head(mtcars_norm)

mtcars$mpg_normalized = min_max_normalize(mtcars$mpg)

head(mtcars)

install.packages("dplyr")

chooseCRANmirror()

library(dplyr)

mycars_normalized_df <- mtcars %>%
  mutate(across(where(is.numeric), min_max_normalize))

head(mycars_normalized_df)

hist(mtcars$mpg,
mian = "histogram of mpg(original)",
xlab = "mpg",
col ="lightblue")

hist(mtcars$mpg_normalized,
     main = "Histogram of MPG (Normalized)",
     xlab = "Normalized MPG",
     col = "lightgreen")


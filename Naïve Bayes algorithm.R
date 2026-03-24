instal library using menu
install.packages("e1071")
# Load required library
library(e1071)

# Load dataset
data(iris)

# View dataset
head(iris)

# Split data into training (70%) and testing (30%) sets
set.seed(456)
index <- sample(1:nrow(iris), 0.7 * nrow(iris))
index
train_data <- iris[index, ]
train_data
test_data <- iris[-index, ]
test_data

nrow(train_data)
nrow(test_data)


# Train Naïve Bayes model
nb_model <- naiveBayes(Species ~ ., data = train_data)

# Prediction
predictions <- predict(nb_model, test_data)
predictions

# Confusion matrix
conf_matrix <- table(Predicted = predictions, Actual = test_data$Species)
conf_matrix

# Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
accuracy
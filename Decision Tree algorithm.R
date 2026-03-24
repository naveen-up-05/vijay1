install.packages("rpart.plot")
library(rpart)
library(rpart.plot)

# Load dataset
data(iris)

# View dataset
head(iris)

# Split data into training (70%) and testing (30%) sets
set.seed(123)
index <- sample(1:nrow(iris), 0.7 * nrow(iris))
index
train_data <- iris[index, ]
head(train_data)
nrow(train_data)
test_data <- iris[-index, ]
head(test_data)
nrow(test_data)

# Train Decision Tree model
dt_model <- rpart(Species ~ ., data = train_data, method = "class")

# Plot Decision Tree
rpart.plot(dt_model)

# Prediction
predictions <- predict(dt_model, test_data, type = "class")
predictions

# Confusion Matrix
conf_matrix <- table(Predicted = predictions, Actual = test_data$Species)
conf_matrix

# Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
accuracy

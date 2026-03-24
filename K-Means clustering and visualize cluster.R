# Load dataset
data(iris)
head(iris)

# Select numeric features
iris_data <- iris[, 1:4]
head(iris_data)


# Standardize data
iris_scaled <- scale(iris_data)
head(iris_scaled)

# Apply K-Means clustering (K = 3)
set.seed(123)
kmeans_result <- kmeans(iris_scaled, centers = 3)
kmeans_result$centers


# View cluster assignments
kmeans_result$cluster
table(kmeans_result$cluster)

# Add cluster labels to dataset
iris_clustered <- data.frame(iris_data, Cluster = as.factor(kmeans_result$cluster))

# View clustered data
head(iris_clustered[iris_clustered$Cluster == 1, ])
head(iris_clustered[iris_clustered$Cluster == 2, ])
head(iris_clustered[iris_clustered$Cluster == 3, ])

# Visualize clusters using first two features
plot(iris_data$Sepal.Length, iris_data$Sepal.Width,
     col = kmeans_result$cluster,
     pch = 19,
     main = "K-Means Clustering on Iris Dataset",
     xlab = "Sepal Length",
     ylab = "Sepal Width")

# Compare clusters with actual species
table(kmeans_result$cluster, iris$Species)

conf_matrix <- table(iris$Species, kmeans_result$cluster)

accuracy <- sum(apply(conf_matrix, 1, max)) / sum(conf_matrix)
accuracy

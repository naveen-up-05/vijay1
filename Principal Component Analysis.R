# Load dataset
data(iris)

# View dataset
head(iris)

# Select numeric columns
iris_data <- iris[, 1:4]
head(iris_data)

# Apply PCA with scaling
pca_result <- prcomp(iris_data, scale. = TRUE)

# PCA summary
summary(pca_result)

# Eigenvalues (variance of components)
pca_result$sdev^2

# Proportion of variance
pca_result$sdev^2 / sum(pca_result$sdev^2)

# Reduce to first two principal components
pca_data <- pca_result$x[, 1:2]

# View reduced dataset
head(pca_data)

# Scree plot
plot(pca_result, type = "l")

# Scatter plot of first two principal components
plot(pca_data, col=iris$Species, pch=19,
     xlab="PC1", ylab="PC2", main="PCA: PC1 vs PC2")
legend("topright", legend=levels(iris$Species),
       col=1:3, pch=19)
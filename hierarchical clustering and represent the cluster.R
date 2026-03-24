# Load the iris dataset
data(iris)

# View first 10 rows
head(iris, 10)

# Select only numeric columns (remove species)
iris_data <- iris[, 1:4]

# Standardize the data
iris_scaled <- scale(iris_data)

# View scaled data
head(iris_scaled)

# Compute Euclidean distance matrix
dist_matrix <- dist(iris_scaled, method = "euclidean")

# Convert distance object to matrix and view first 6x6 values
as.matrix(dist_matrix)[1:6, 1:6]

# Check dimension of distance matrix
dim(as.matrix(dist_matrix))

# Perform hierarchical clustering using complete linkage
hc_result <- hclust(dist_matrix, method = "complete")

# Display clustering result
hc_result

# Plot dendrogram
plot(hc_result,
     main = "Hierarchical Clustering Dendrogram",
     xlab = "Samples",
     ylab = "Height")

# Cut the dendrogram to create 3 clusters
clusters <- cutree(hc_result, k = 3)

# Display cluster assignments
clusters

# Add cluster labels to dataset
iris_clustered <- data.frame(iris_data, Cluster = as.factor(clusters))

# View clustered dataset
iris_clustered

# View first few rows of each cluster
head(iris_clustered[iris_clustered$Cluster == 1, ])
head(iris_clustered[iris_clustered$Cluster == 2, ])
head(iris_clustered[iris_clustered$Cluster == 3, ])

# Count number of samples in each cluster
table(clusters)

# Compare clusters with actual species
table(clusters, iris$Species)

# Draw rectangles around clusters in dendrogram
rect.hclust(hc_result, k = 3, border = "red")
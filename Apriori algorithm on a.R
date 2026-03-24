
install.packages("arules")
 install.packages("arulesViz", dependencies = TRUE)

# Load required libraries
library(arules)
library(arulesViz)

# Load Groceries dataset
data(Groceries)

# Inspect dataset
summary(Groceries)
inspect(Groceries[1:5])

# Apply Apriori algorithm
rules <- apriori(Groceries, 
                 parameter = list(supp = 0.01, conf = 0.5))

# Check number of rules generated
length(rules)

# View top 10 rules sorted by lift
inspect(head(sort(rules, by = "lift", decreasing = TRUE), 10))

# View top 10 rules sorted by confidence
inspect(head(sort(rules, 
                  by = "confidence", 
                  decreasing = TRUE), 10))

# Filter strong rules (lift > 2)
strong_rules <- subset(rules, lift > 2)

# View strong rules
inspect(head(sort(strong_rules, 
                  by = "lift", 
                  decreasing = TRUE), 10))

# Plot top frequent items
itemFrequencyPlot(Groceries, topN = 10)

# Plot top frequent items (absolute count)
itemFrequencyPlot(Groceries, topN = 10, type = "absolute")

# Save rules to CSV file
write(rules, file = "association_rules.csv", sep = ",", quote = TRUE)

# Check working directory
getwd()
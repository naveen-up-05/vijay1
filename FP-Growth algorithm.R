# Load libraries
library(arules)
library(arulesViz)

# Load Groceries dataset
data(Groceries)

# View dataset summary
summary(Groceries)

# Inspect first 5 transactions
inspect(Groceries[1:5])

# Apply ECLAT algorithm to generate frequent itemsets
itemsets <- eclat(Groceries,
                  parameter = list(supp = 0.01,
                                   maxlen = 5))

# Check number of frequent itemsets
length(itemsets)

# Generate association rules from frequent itemsets
rules_eclat <- ruleInduction(itemsets,
                             Groceries,
                             confidence = 0.5)

# Check number of rules
length(rules_eclat)

# View top 10 rules by lift
inspect(head(sort(rules_eclat,
                  by = "lift",
                  decreasing = TRUE), 10))

# Filter strong rules (lift > 2)
strong_rules_eclat <- subset(rules_eclat, lift > 2)

# Inspect strong rules
inspect(head(sort(strong_rules_eclat,
                  by = "lift",
                  decreasing = TRUE), 10))

# Plot top frequent items
itemFrequencyPlot(Groceries, topN = 10)

# Save rules to CSV
write(rules_eclat,
      file = "eclat_rules.csv",
      sep = ",",
      quote = TRUE)

# Show working directory
getwd()
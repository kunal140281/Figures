library(ggplot2)  # to generate plot
library(dplyr)
library(officer)  # to export plot to rtf
set.seed(123)  # For reproducibility
data <- data.frame(
  group = rep(c("A", "B", "C"), each = 50),
  value = c(rnorm(50, mean = 10, sd = 2),
            rnorm(50, mean = 12, sd = 3),
            rnorm(50, mean = 8, sd = 2.5))
)

# Create boxplot
ggplot(data, aes(x = group, y = value, fill = group)) +
  geom_boxplot() +
  labs(title = "Boxplot Example by Group",
       x = "Group",
       y = "Value") +
  theme_minimal() +
  scale_fill_manual(values = c("#1f77b4", "#ff7f0e", "#2ca02c"))
# Explanation:

# The code creates a sample dataset with three groups (A, B, C) and random normal values
# geom_boxplot() creates the boxplot
# aes(x = group, y = value) maps groups to x-axis and values to y-axis
# fill = group adds different colors to each group
# labs() sets the title and axis labels
# theme_minimal() applies a clean theme
# scale_fill_manual() sets custom colors for better visualization
# This code will produce a boxplot showing the distribution of values for each group, with each box colored differently.











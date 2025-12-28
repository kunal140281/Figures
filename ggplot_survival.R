# Load required libraries
library(ggplot2)
library(survival)
library(survminer)

# Create sample survival data
set.seed(123)
data <- data.frame(
  time = rexp(100, rate = 0.02),  # Survival times
  event = sample(c(0, 1), 100, replace = TRUE, prob = c(0.3, 0.7)),  # Censoring status (0=censored, 1=event)
  group = sample(c("Treatment", "Control"), 100, replace = TRUE)
)

# Fit Kaplan-Meier survival model
km_fit <- survfit(Surv(time, event) ~ group, data = data)

# Create survival plot using ggsurvplot
p <- ggsurvplot(
  km_fit,
  data = data,
  pval = TRUE,              # Show p-value of log-rank test
  conf.int = TRUE,          # Show confidence intervals
  risk.table = TRUE,        # Add risk table below plot
  palette = c("#E41A1C", "#377EB8"),  # Custom colors for groups
  ggtheme = theme_minimal(),  # Apply minimal theme
  title = "Kaplan-Meier Survival Curves by Group",
  xlab = "Time (months)",
  ylab = "Survival Probability"
)

# Convert ggsurvplot to ggplot object and print
p$plot + 
  theme(
    plot.title = element_text(hjust = 0.5, size = 14),
    legend.position = "top"
  )
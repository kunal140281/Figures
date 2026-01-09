install.packages("ggplot2")

library(ggplot2)
library(dplyr)


# Sample clinical response data
response_data <- data.frame(
  PatientID = paste0("P", 1:100),
  Arm = sample(c("Treatment A", "Treatment B"), 100, replace = TRUE),
  Response = sample(c("CR", "PR", "SD", "PD"), 100, replace = TRUE, prob = c(0.2, 0.3, 0.3, 0.2))
)

# test plot
test <- ggplot(response_data, aes(x= Arm, y=Response))

test <- response_data %>% ggplot(aes(x= Arm, y=Response))

test
print(test)

# Bar plot
bar <- ggplot(response_data, aes(x = Response, fill = Arm)) +
  geom_bar() +                              #  position = "stack" (default), position = "stack"
  labs(
    title = "Treatment Response by Arm",
    x = "Response Type", 
    y = "Number of Patients_all",
    fill = "Treatment Arm"
  ) +
  theme_minimal()

bar

### **2. Box Plot (Lab Values Over Time)**
# **Scenario**: Compare lab values (e.g., hemoglobin) across study visits.

# Simulated lab data
lab_data <- data.frame(
  PatientID = rep(paste0("P", 1:50), each = 3),
  Visit = rep(c("Baseline", "Week 4", "Week 8"), 50),
  Hemoglobin = rnorm(150, mean = 12, sd = 2)
)

# Box plot
lab1 <- ggplot(lab_data, aes(x = Visit, y = Hemoglobin, fill = Visit)) +
  geom_boxplot() +
  labs(
    title = "Hemoglobin Levels Over Time",
    x = "Study Visit", 
    y = "Hemoglobin (g/dL)"
  ) +
  theme_classic()

lab1

### **3. Kaplan-Meier Survival Curve**
  # **Scenario**: Plot survival probability by treatment arm.

# install.packages("survival")
# library(survival)
# library(survminer)
# 
# # Simulated survival data
# surv_data <- data.frame(
#   PatientID = paste0("P", 1:100),
#   Arm = sample(c("Treatment A", "Treatment B"), 100, replace = TRUE),
#   Time = round(runif(100, min = 30, max = 365)),  # Days to event/censoring
#   Status = sample(0:1, 100, replace = TRUE)       # 0 = censored, 1 = event
# )
# 
# # Fit survival model
# fit <- survfit(Surv(Time, Status) ~ Arm, data = surv_data)
# 
# # Plot
# ggsurvplot(fit, data = surv_data, risk.table = TRUE, 
#            title = "Survival Probability by Treatment Arm",
#            xlab = "Time (Days)", ylab = "Survival Probability",
#            legend.title = "Arm", palette = "jco")


# **Key Learning**:  
#   - Uses `survminer::ggsurvplot()` for survival curves.  
# - `risk.table = TRUE` adds patient counts at risk.

---
  
### **4. Adverse Event Heatmap**
  # **Scenario**: Visualize frequency of adverse events (AEs) by grade and system organ class (SOC).


# Simulated AE data
ae_data <- data.frame(
  SOC = rep(c("Cardiac", "Nervous", "Gastrointestinal"), each = 5),
  AE = rep(c("AE1", "AE2", "AE3", "AE4", "AE5"), 3),
  Grade = sample(1:3, 15, replace = TRUE)
)

# Heatmap
ae1 <- ggplot(ae_data, aes(x = AE, y = SOC, fill = Grade)) +
  geom_tile(color = "white") +
  scale_fill_gradient(low = "lightblue", high = "red") +
  labs(
    title = "Adverse Event Frequency by Grade and SOC",
    x = "Adverse Event", 
    y = "System Organ Class"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


# **Key Learning**:  
#   - `geom_tile()` for heatmaps.  
# - `scale_fill_gradient()` for color scales.


### **5. Swimmer Plot (Patient Timelines)**
  # **Scenario**: Show treatment duration and response for each patient (as in your original question).

# Swimmer plot (simplified)
ggplot(swimmer_data, aes(y = reorder(PatientID, StartDay))) +
  geom_segment(aes(x = StartDay, xend = EndDay, yend = PatientID, color = Arm), 
               linewidth = 3, alpha = 0.7) +
  geom_point(aes(x = EndDay, shape = Response), size = 2) +
  labs(
    title = "Patient Treatment Timelines",
    x = "Study Day", 
    y = "Patient ID",
    color = "Arm", 
    shape = "Response"
  ) +
  theme_minimal()


# **Key Learning**:  
#   - `geom_segment()` for timelines.  
# - `reorder()` to sort patients by start day.

### **How to Save Plots for Presentations**

# Save as PDF (vector format)
ggsave("plot.pdf", width = 8, height = 6, dpi = 300)

# Save as PNG (raster format)
ggsave("plot.png", width = 8, height = 6, dpi = 300)

#-------------------------------------------------------------------------------
# Swimmer plot creation program
#-------------------------------------------------------------------------------

library(ggplot2)  # to generate plot
library(dplyr)
library(officer)  # to export plot to rtf

# Your data
swimmer_data <- data.frame(
  PatientID = paste0("P", 1:20),
  Arm = sample(c("Treatment A", "Treatment B"), 20, replace = TRUE),
  StartDay = sample(1:50, 20, replace = TRUE),
  Duration = sample(40:100, 20, replace = TRUE),
  Response = sample(c("Complete", "Partial", "Stable", "Progression"), 20, replace = TRUE)
) %>%
  mutate(EndDay = StartDay + Duration)

# Create the plot
swimmer_plot <- ggplot(swimmer_data, aes(y = reorder(PatientID, -StartDay))) +
  geom_segment(aes(x = StartDay, xend = EndDay, yend = PatientID, color = Arm), linewidth = 4) +
  geom_point(aes(x = EndDay, shape = Response), size = 3, color = "black") +
  scale_x_continuous(name = "Study Day") +
  scale_y_discrete(name = "Patient ID") +
  theme_minimal() +
  labs(
    title = "Swimmer Plot of Treatment Duration",
    subtitle = "Clinical Trial Patient Timelines",
    color = "Treatment Arm", 
    shape = "Response Type"
  )

swimmer_plot
# Create a new Word doc
doc <- read_docx()

# Add the plot to the document (using the modern function)
doc <- body_add_gg(doc, value = swimmer_plot, width = 6, height = 6)

# Specify the full path where you want to save the file (must use .docx extension)
output_path <- "D:/R_Training/R_2025/TLF/onco_plot.docx"  #change path

# Save the document
print(doc, target = output_path)


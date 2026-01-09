# create boxplot
# step1: clear environment
rm(list=ls())

# step2: Load required libraries
library(pharmaverseadam)
library(dplyr)
library(ggplot2)

# step3: Load ADSL dataset
data(adsl)

# Create new variable for sex to match the output

adsl <- adsl %>%  mutate(SEX1 =case_when(
  SEX =="F" ~"Female",
  SEX == "M" ~ "Male",
  TRUE ~ NA
  
) )


# Start ggplot: define datset + aesthetics

ggplot(adsl,aes(x = SEX1, fill = TRT01A))+
  
# Bar chrt with dodged bars(side by side)
  geom_bar(position = "dodge")+

# add axis labels, title, subtitle, captions
labs(
  x = NULL,
  y = "Count of patients",
  title ="STUDY NO: XXVI, \n protocol no: CSG1101",
  subtitle = "Treatmentwise Gender Counts",
  caption = ''
)+
  theme_minimal() +
# Manually fill colour for treatment group
  
  scale_fill_manual(
    name = "treatment group",
    values = c("#1f77b4", "#ff7f0e", "#2ca02c","darkgrey")
    
  )+
  
  # Format Y axis
  scale_y_continuous(
    breaks = seq(0,80,by = 5),
    limits = c(0, 80),
    expand = c(0, 0),
    name = "subject count"
  )+

# Add padding/space for x axis
  scale_x_discrete(
    expand = c(0.35,0))+ 
  
  # aooly white background theme
  theme_classic() +  # Base white theme
  theme(
    # Additional customizations
    panel.background = element_rect(fill = "white", color = NA),
    plot.background = element_rect(fill = "white", color = NA),
    panel.grid.major = element_line(color = "grey90"),  # Light gridlines
    panel.grid.minor = element_line(color = "grey95"),
    legend.position = "bottom"
  )
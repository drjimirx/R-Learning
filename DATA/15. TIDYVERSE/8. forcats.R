#forcats is designed for working with factors, especially categorical variables.

# Sex
# Treatment group
# Disease stage
# Severity
# Education category
# Clinical outcome categories

library(tidyverse)
severity <- fct_relevel(
  severity,
  "Mild",
  "Moderate",
  "Severe"
)

#Suppose you want to order treatment groups according to median BMI.
patients %>%
  mutate(
    treatment = fct_reorder(
      treatment,
      bmi
    )
  )


#Rename Factor Levels
#Suppose:
  sex <- factor(
    c("M", "F", "M")
  )
#You can rename levels:
  sex <- fct_recode(
    sex,
    Male = "M",
    Female = "F"
  )
# Now the categories are:
#   Male
# Female
  
  
  



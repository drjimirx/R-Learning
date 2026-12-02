pivot_longer()
Basic syntax:
  data |>
  pivot_longer(
    cols = columns_to_reshape,
    names_to = "name",
    values_to = "value"
  )


patients_wide <- data.frame(
  patient_id = c(1, 2, 3),
  baseline = c(140, 150, 135),
  month1 = c(135, 145, 130),
  month3 = c(130, 138, 128)
)
library(tidyverse)
#we want to convert it to long format of patient_id, time and bp
patients_long <- patients_wide |>
  pivot_longer(
    cols = c(baseline, month1, month3),
    names_to = "time",
    values_to = "SBP"
  )

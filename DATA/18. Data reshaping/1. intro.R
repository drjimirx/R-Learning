# Data reshaping means changing the structure or layout of a dataset without necessarily changing the underlying information.
# In real-world medical research, the same data can be stored in different formats depending on what you want to do with it.
# The two most important structures are:
#   Wide format → one observation has multiple columns for repeated measurements.
# Long format → repeated measurements are stored in multiple rows.
# In modern R, especially with tidyr, the two main functions are:
pivot_longer()
# and
pivot_wider()
# These are extremely important for:
#   Repeated measurements
# Longitudinal studies
# Clinical trials
# Laboratory data
# Before-and-after studies
# Follow-up studies
# Time-series-like patient measurements
# Statistical analysis and visualization

#wide format
patients_wide <- data.frame(
  patient_id = c(1, 2, 3),
  baseline = c(140, 150, 135),
  month1 = c(135, 145, 130),
  month3 = c(130, 138, 128)
)
#Each patient occupies one row.


#long format
#In long format, repeated measurements are represented by multiple rows.
#Long format is often preferred for data analysis because each row can represent one observation at one time point.


#The functions pivot_longer() and pivot_wider() are provided by tidyr.

pivot_longer()
#Basic syntax:
  data |>
  pivot_longer(
    cols = columns_to_reshape,
    names_to = "name",
    values_to = "value"
  )

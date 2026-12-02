# Once you are comfortable with the basics, learn across().
# Suppose you want the mean of several variables:

patients %>%
  summarise(
    across(
      c(age, weight, sbp),
      mean,
      na.rm = TRUE
    )
  )

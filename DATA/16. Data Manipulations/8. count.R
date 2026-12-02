#count() is a convenient shortcut for counting categories.

patients %>%
  count(diagnosis)

patients %>%
  count(sex)

#counting with sex and diagnosis
patients %>%
  count(
    sex,
    diagnosis
  )

#plus sorting in descending order of frequency
patients %>%
  count(
    diagnosis,
    sort = TRUE
  )



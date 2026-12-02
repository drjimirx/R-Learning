patients %>%
  rename(
    patient_age = age,
    systolic_bp = sbp,
    patient_sex = sex
  )

#If you want the change to persist:
  patients <- patients %>%
  rename(
    patient_age = age
  )

patients |>
  filter(age >= 18) |>
  mutate(BMI = weight / height^2) |>
  group_by(sex) |>
  summarise(
    n = n(),
    mean_age = mean(age),
    mean_BMI = mean(BMI)
  )

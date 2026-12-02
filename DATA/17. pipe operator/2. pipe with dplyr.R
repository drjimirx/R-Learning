patients <- data.frame(
  name = c("Ram", "Sita", "Hari", "Gita", "Mina"),
  age = c(25, 17, 40, 22, 30),
  sex = c("Male", "Female", "Male", "Female", "Female"),
  weight = c(70, 55, 80, 60, 65),
  height = c(1.75, 1.60, 1.80, 1.65, 1.70)
)

patients |>
  filter(age > 18) |>
  select(name, age, sex)

patients |>
  filter(age > 18, sex == "Female")

#You can select columns:
  patients |>
  select(name, age, sex)
#Remove a column:
  patients |>
  select(-name)
#Select several columns:
  patients |>
  select(name, age, weight)


#pipe with mutate
patients |>
    mutate(BMI = weight / height^2)

patients |>
  mutate(BMI = weight / height^2) |>
  select(name, age, BMI)

#Sort patients by age:
  patients |>
  arrange(age)
#Descending order:
  patients |>
  arrange(desc(age))
#Multiple sorting variables:
  patients |>
  arrange(sex, age)

#with summarise 
patients |>
    summarise(
      mean_age = mean(age),
      median_age = median(age),
      minimum_age = min(age),
      maximum_age = max(age)
    )

#Suppose we want the mean age separately for males and females:
patients |>
  group_by(sex) |>
  summarise(mean_age = mean(age))

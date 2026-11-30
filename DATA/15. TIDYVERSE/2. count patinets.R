patients <- tibble(
  id = 1:10,
  age = c(23, 45, 67, 34, 52, 71, 29, 48, 60, 38),
  sex = c(
    "M", "F", "M", "F", "M",
    "M", "F", "F", "M", "F"
  ),
  bmi = c(
    21.5, 28.4, 31.2, 24.7, 29.8,
    32.1, 22.8, 27.4, 30.5, 25.9
  ),
  diabetes = c(
    "No", "Yes", "Yes", "No", "Yes",
    "Yes", "No", "No", "Yes", "No"
  ),
  sbp = c(
    118, 135, 152, 124, 142,
    160, 116, 130, 148, 128
  )
)
#simple count
patients %>% 
  count(sex)

#create cross tabulations
patients %>% 
  count(
    sex,
    diabetes
    )

#select() is used to choose specific variables/columns from a dataset.

# Basic syntax:
#   select(data, column1, column2)
patients %>%
  select(
    age,
    sex,
    weight
  )

patients %>%
  select(
    age,
    sex,
    sbp
  )

#Remember that R is case-sensitive.

#This keeps everything except weight
patients %>%
  select(
    -weight
  )

#Select a Range of Columns
patients %>% 
  select(
    age:sbp
  )

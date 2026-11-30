#Find unique values:
  patients %>%
  distinct(sex)
  
#Unique combinations:
  patients %>%
  distinct(
    sex,
    diabetes
  )

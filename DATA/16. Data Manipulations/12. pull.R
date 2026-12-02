#Suppose you want the age column as a vector:
  patients %>%
  pull(age)

  select(patients, age) #this is different

  #because select() returns a data frame/tibble, whereas pull() extracts the column as a vector.  
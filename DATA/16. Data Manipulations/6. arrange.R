#arrange() sorts rows.
#Sort by age:
  
#default ascending order
patients %>%
  arrange(age)

#descending order
  patients %>%
    arrange(
      desc(age)
    )
  
  
#sort by mutiple variable
  patients %>%
    arrange(
      sex,
      age
    )

  #This is useful when preparing datasets for inspection  
# A pipe operator connects multiple operations together.
# The modern R pipe is:
  |> #moder
    %>% #traditional
#   It can be read as:
#   "Take the result from the left and pass it to the next function on the right."
# For example:
  data |> filter(age > 18)
# This means:
#   Start with data
# Pass data to filter()
# Keep observations where age > 18
# Conceptually:
#   data → filter(age > 18)


  
#Suppose we have a dataset:
  patients <- data.frame(
    name = c("Ram", "Sita", "Hari", "Gita"),
    age = c(25, 17, 40, 22),
    sex = c("Male", "Female", "Male", "Female"),
    BMI = c(23.5, 21.2, 27.1, 24.8)
  )
  
  # Suppose we want to:
  # select patients older than 18
  # group them by sex
  # calculate mean age
  # Without pipes, we could write:
  
  summarise(
    group_by(
      filter(patients, age > 18),
      sex
    ),
    mean_age = mean(age)
  )
  #This works, but it becomes difficult to read as the number of operations increases.
  
  # Using the Pipe Operator
  # The same analysis can be written:
    patients |>
    filter(age > 18) |>
    group_by(sex) |>
    summarise(mean_age = mean(age))
  # This is much easier to understand.
   
    #basic syntax
     #object |>
     # function()
        
  age <- c(35, 20, 40, 25, 30)
  age |>
    sort() |>
    rev()
  
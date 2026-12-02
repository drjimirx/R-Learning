# mutate() is one of the most important dplyr functions.
# It creates a new variable or modifies an existing one.
# Basic syntax:
#   mutate(
#     data,
#     new_variable = calculation
#     )


#if just need answer in console
patients %>%
  mutate(
    bmi = weight/(height*height)
  )


#if i had to. save result and changes database
 patients <- patients %>%
   mutate(
     bmi = weight/(height*height)
   )

 #multiple variable
 patients <- patients %>%
   mutate(
     BMI = weight / height^2,
     obese = BMI >= 30
   )
#create age group usinh case_when
 patients <- patients %>%
   mutate(
     age_group = case_when(
       age < 40 ~ "<40",
       age < 60 ~ "40-59",
       TRUE ~ "60+"
     )
   )
 
 #create htn order
 patients <- patients %>%
   mutate(
     high_sbp = sbp >= 140
   )
 
  
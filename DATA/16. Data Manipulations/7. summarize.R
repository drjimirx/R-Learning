#summarise() reduces multiple observations into summary values.


#basic
patients %>%
  summarise(
    mean_age = mean(age)
  )

#multiple summary
summary(patients$age)
 #or
patients %>%
  summarise(
    mean_age = mean(age),
    median_age = median(age),
    sd_age = sd(age),
    min_age = min(age),
    max_age = max(age)
  )


#for bmi
patients %>%
  summarise(
    mean_bmi = mean(bmi),
    median_bmi = median(bmi),
    sd_bmi = sd(bmi)
  )

#if i want to. exclude missing values
patients %>% 
  summarise(
    mean_age = mean(age),
    na.rm = TRUE
  )



#SUMMARY OF SBP
patients %>%
summarise(
  mean_sbp = mean(
    sbp,
    na.rm = TRUE
  ),
  sd_sbp = sd(
    sbp,
    na.rm = TRUE
  ),
  median_sbp = median(
    sbp,
    na.rm = TRUE
  )
)



# Inside summarise(), use:
#   n()
# to count rows.
patients %>%
  summarise(
    total_patients = n()
  )

#group_by() is usually used together with summarise().
#Calculate mean age separately for males and females.
patients %>%
  group_by(sex) %>%
  summarise(
    mean_age = mean(age)
  )

#Calculate mean BMI by sex:
patients %>%
  group_by(sex) %>%
  summarise(
    mean_age = mean(bmi)
  )

#multple group statistics
patients %>%
  group_by(sex) %>%
  summarise(
    n = n(),
    mean_age = mean(age),
    mean_BMI = mean(BMI),
    mean_sbp = mean(sbp)
  )
#grouping by diagnosis
patients %>%
  group_by(diagnosis) %>%
  summarise(
    n = n(),
    mean_age = mean(age),
    mean_sbp = mean(sbp)
  )


#we can group by more  than one variable
patients %>%
  group_by(diagnosis, sex) %>%
  summarise(
    n = n(),
    mean_age = mean(age),
    mean_sbp = mean(sbp)
  )

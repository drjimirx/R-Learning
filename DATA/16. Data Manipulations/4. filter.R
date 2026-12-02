#filter() selects observations/rows according to a condition.



#Basic syntax:
#filter(data, condition)

#filtering age more than 45 years
patients %>%
  filter(
    age >45
  )


#select male patients only
patients %>%
  filter(
    sex == "M"
  )

#selects the patients with diagnosis appendicitis
patients %>% 
  filter(
  diagnosis == "Appendicitis"
  )


#multiple arguments 
#supppsoe i need male patients ages more than 40
patients %>%
  filter(
  sex == "M" &
    age >= 40
  )
# suppose i want patients age more than 50 years or male patients
patients %>%
  filter(
    age >= 40 |
      sex == 'M'
  )

#%in% — Very Useful for Filtering
#instead of 
patients %>%
  filter(
    diagnosis == "Appendicitis" |
      diagnosis == "Cholecystitis"
  )


#i would prefer
patients %>%
  filter(
    diagnosis %in% c("Appendicitis","Cholecystitis")
  )



#select male more than 50 years with diabetes
patients %>%
  filter(
    age >50 &
    sex == "M" &
    diagnosis == "Diabetes"
  )

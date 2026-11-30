#tidyr focuses on tidying and reshaping data.
#Important functions:
library(tidyr)
pivot_longer()
pivot_wider()
drop_na()
replace_na()
separate()
unite()

bp_wide <- tibble(
  id = 1:3,
  baseline = c(150, 160, 145),
  week4 = c(140, 150, 138),
  week8 = c(130, 142, 128)
)


bp_long <- bp_wide %>%
  pivot_longer(
    cols = c(
      baseline,
      week4,
      week8
    ),
    names_to = "visit",
    values_to = "sbp"
  )

#change back
bp_wide2 <- bp_long %>%
  pivot_wider(
    names_from = visit,
    values_from = sbp
  )


#handling missing data
x <- c(
  10,
  20,
  NA,
  40
)
#Remove missing observations:
  x %>%
  drop_na()
#For a dataset:
  patients %>%
  drop_na(bmi)
#This removes rows where BMI is missing.

#Replace missing values:
    patients %>%
    mutate(
      bmi = replace_na(
        bmi,
        median(bmi, na.rm = TRUE)
      )
    )
  

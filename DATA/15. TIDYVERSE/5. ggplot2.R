# The basic structure is:
#   ggplot(
#     data,
#     aes(
#       x = variable1,
#       y = variable2
#     )
#   ) +
#   geom_*
#   

#scaterplot 
library(tidyverse)
ggplot(
  patients,
  aes(
    x = age,
    y = bmi
  )
)+
geom_point()

#grouping
#Scatterplot With Grouping
ggplot(
  patients,
  aes(
    x = age,
    y = bmi,
    color = diabetes
  )
)+
geom_point()

#histogram
ggplot(
  patients,
  aes(age)
)+
geom_histogram()



#boxplot
ggplot(
  patients,
  aes(
    x = diabetes,
    y = bmi
  )
)+
geom_boxplot()


#number of patients by sex
ggplot(
  patients,
  aes(
    x = sex
  )
)+
geom_bar()


#age vs bmi separate graphs by diabetes using facet_wrap()
ggplot(
  patients,
  aes(
    x = age,
    y = bmi
  )
)+
geom_point()+
facet_wrap(
~ diabetes
)


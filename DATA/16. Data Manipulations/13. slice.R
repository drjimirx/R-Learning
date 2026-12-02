#For example, first five patients:
  patients %>%
  slice(1:5)
#Last patient:
  patients %>%
  slice(n())
#This is useful when you need observations based on their position rather than a clinical condition.

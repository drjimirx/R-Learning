#We will use the following dataset throughout this note.
patients <- data.frame(
  patient_id = 1:10,
  age = c(23, 45, 67, 34, 52, 71, 29, 48, 60, 38),
  sex = c(
    "M", "F", "M", "F", "M",
    "M", "F", "F", "M", "F"
  ),
  weight = c(
    55, 72, 85, 60, 78,
    90, 58, 68, 82, 65
  ),
  height = c(
    1.65, 1.70, 1.75, 1.60, 1.72,
    1.78, 1.62, 1.68, 1.74, 1.65
  ),
  diagnosis = c(
    "Appendicitis",
    "Cholecystitis",
    "Diabetes",
    "Appendicitis",
    "Hypertension",
    "Diabetes",
    "Appendicitis",
    "Cholecystitis",
    "Hypertension",
    "Appendicitis"
  ),
  sbp = c(
    118, 135, 152, 124, 142,
    160, 116, 130, 148, 128
  )
)

# 1. Pretend we are loading and cleaning a dataset here
# (For this example, we will just create a small dataframe from scratch)
lab_demographics <- data.frame(
  group = c("Control", "Treatment A", "Treatment B"),
  target_n = c(100, 50, 50),
  active = c(TRUE, TRUE, FALSE)
)


library(dplyr)
library(ggplot2)
# Sample data frame
df <- data.frame(
  category = rep(c("A", "B", "C"), each = 10),
  value = c(rnorm(10, mean = 5), rnorm(10, mean = 7), rnorm(10, mean = 6))
)
# Calculate mean and standard deviation for each category
summary_df <- df %>%
  group_by(category) %>%
  summarise(
    mean_value = mean(value),
    sd_value = sd(value)
  )

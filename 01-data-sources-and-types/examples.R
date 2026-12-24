# ==============================================================================
# 01. Data Sources, Types & Measurement Scales — R / RStudio Examples
# ==============================================================================
# Prerequisite: install.packages("tidyverse")  # Run once if not installed
library(tidyverse)

# ------------------------------------------------------------------------------
# 1. Inspecting R's Seven Core Data Types in a Tidy Tibble
# ------------------------------------------------------------------------------
# A tidy dataset follows three rules:
#   1) Each variable is a column
#   2) Each observation is a row
#   3) Each value is a single cell

survey_sample <- tibble(
  respondent_id = 1L:6L,                                       # <int>  Discrete / ID
  height_cm     = c(165.4, 178.0, 160.2, 182.5, 171.0, NA),    # <dbl>  Continuous (Ratio)
  city          = c("North", "South", "East", "North", "West", "East"), # <chr> Text
  employed      = c(TRUE, FALSE, FALSE, TRUE, TRUE, FALSE),    # <lgl>  Logical / Binary
  survey_date   = as.Date("2026-03-01") + 0:5,                 # <date> Temporal (Date)
  submitted_at  = as.POSIXct("2026-03-01 09:00:00") + (0:5) * 3600 # <dttm> Date-time
)

# Inspect column names, data types, and first values
glimpse(survey_sample)


# ------------------------------------------------------------------------------
# 2. Nominal vs. Ordinal Categorical Variables (Factors in R)
# ------------------------------------------------------------------------------
# Nominal variable: categories have NO natural order
transport <- factor(c("Bus", "Walk", "Car", "Bus", "Bike", "Walk"))
levels(transport)
table(transport)

# Ordinal variable: categories HAVE a natural order (e.g., Education or Likert 1-5)
raw_satisfaction <- c("Low", "High", "Medium", "High", "Low", "Medium")

# Pitfall: default factor() sorts levels alphabetically (High, Low, Medium)!
bad_ordinal <- factor(raw_satisfaction)
levels(bad_ordinal)

# Correct approach: explicitly define level order and set ordered = TRUE
good_ordinal <- factor(
  raw_satisfaction,
  levels  = c("Low", "Medium", "High"),
  ordered = TRUE
)
levels(good_ordinal)

# Ordered factors allow meaningful rank comparisons (<, >, >=, min, max)
good_ordinal >= "Medium"
min(good_ordinal)
max(good_ordinal)


# ------------------------------------------------------------------------------
# 3. Why Questionnaire Design Matters: Free Text vs. Controlled Options
# ------------------------------------------------------------------------------
# Free-text inputs create fragmented categories that require cleaning later
messy_gender <- tibble(
  gender = c("Female", "female", "F", "f", "Male", "male", "M")
)

# R treats every spelling variation as a completely separate category
messy_gender %>%
  count(gender)


# ------------------------------------------------------------------------------
# 4. Population vs. Sample & Effect of Sample Size
# ------------------------------------------------------------------------------
# Treat the built-in diamonds dataset (53,940 rows) as our "population"
pop_mean_price <- mean(diamonds$price)
pop_mean_price

set.seed(42)  # Ensures reproducible random sampling

# Compare sample means across different sample sizes (n = 5, 30, 500)
sample_5   <- diamonds %>% slice_sample(n = 5)   %>% summarise(n = n(), mean_price = mean(price))
sample_30  <- diamonds %>% slice_sample(n = 30)  %>% summarise(n = n(), mean_price = mean(price))
sample_500 <- diamonds %>% slice_sample(n = 500) %>% summarise(n = n(), mean_price = mean(price))

bind_rows(sample_5, sample_30, sample_500) %>%
  mutate(
    population_mean = pop_mean_price,
    error = round(mean_price - population_mean, 2)
  )


# ------------------------------------------------------------------------------
# 5. Matching Variable Type to the Right Chart (ggplot2)
# ------------------------------------------------------------------------------
# Explore the built-in mpg dataset (234 cars, 11 variables)
glimpse(mpg)

# (a) Nominal categorical variable (class) -> Bar Chart
ggplot(data = mpg, mapping = aes(x = class)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Car Count by Vehicle Class (Nominal Categorical)",
    x = "Vehicle Class",
    y = "Frequency"
  ) +
  theme_minimal()

# (b) Continuous numerical variable (hwy: highway mpg) -> Histogram
ggplot(data = mpg, mapping = aes(x = hwy)) +
  geom_histogram(binwidth = 2, fill = "darkcyan", color = "white") +
  labs(
    title = "Distribution of Highway Fuel Efficiency (Quantitative Continuous)",
    x = "Highway Miles per Gallon (hwy)",
    y = "Count"
  ) +
  theme_minimal()

# (c) Two continuous numerical variables (displ vs. hwy) -> Scatter Plot
ggplot(data = mpg, mapping = aes(x = displ, y = hwy, color = class)) +
  geom_point(size = 2.5, alpha = 0.8) +
  labs(
    title = "Engine Size vs. Highway Efficiency by Vehicle Class",
    x = "Engine Displacement (liters)",
    y = "Highway MPG",
    color = "Class"
  ) +
  theme_minimal()

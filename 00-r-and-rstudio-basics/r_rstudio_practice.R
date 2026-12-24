# ==============================================================================
# 00. Getting Started with R & RStudio — Hands-On Practice Script
# ==============================================================================
# HOW TO USE THIS SCRIPT IN RSTUDIO:
#   1. Open this file in the Script Editor (top-left pane).
#   2. Place your cursor on any line and press Ctrl + Enter (Cmd + Enter on Mac)
#      to run that line in the Console (bottom-left pane).
#   3. Watch created objects appear in the Environment pane (top-right).
#   4. Plots and Help pages appear in the Output pane (bottom-right).
#   5. Press Alt + Shift + K (Option + Shift + K on Mac) to see all shortcuts.
# ==============================================================================


# ------------------------------------------------------------------------------
# PART 1: Using R as a Calculator
# ------------------------------------------------------------------------------
1 / 200 * 30
(59 + 73 + 2) / 3
2^5                 # Exponentiation
sqrt(144)           # Square root
sin(pi / 2)         # Built-in constant pi


# ------------------------------------------------------------------------------
# PART 2: Creating Objects & Naming Rules
# ------------------------------------------------------------------------------
# Use <- (shortcut: Alt + - on Windows, Option + - on Mac) to assign values.
# Read "x <- 12" as "x gets 12".
x <- 3 * 4
x                   # Inspect the value stored in x

# Recommended naming style: snake_case (lowercase words separated by _)
study_hours_week <- 14.5
study_hours_week

# Tip: Wrap an assignment in parentheses () to assign AND print at the same time
(daily_average <- study_hours_week / 7)

# R is case-sensitive and strict about spelling!
r_rocks <- 2^3
r_rocks
# Try running these two lines (uncomment one at a time) to see the error:
# r_rock
# R_rocks


# ------------------------------------------------------------------------------
# PART 3: Calling Functions, Vectors & Getting Help
# ------------------------------------------------------------------------------
# Functions follow the pattern: function_name(arg1 = val1, arg2 = val2)
seq(1, 10)
seq(from = 0, to = 20, by = 5)
seq(1, 10, length.out = 5)

# Combine multiple values into a vector with c()
exam_scores <- c(85, 92, 78, 90, 88)
mean(exam_scores)
min(exam_scores)
max(exam_scores)
length(exam_scores)

# Missing values (NA) are "contagious" in R
scores_with_na <- c(85, 92, NA, 90, 88)
mean(scores_with_na)                # Returns NA!
mean(scores_with_na, na.rm = TRUE)  # Removes NA before calculating

# Need help? Run ?function_name (or place cursor on the name and press F1)
?seq
?mean

# TIP FOR STUCK CONSOLE (+ prompt):
# If you forget a closing ) or ", R shows a "+" prompt waiting for more input.
# Press Esc in the Console to cancel and try again.


# ------------------------------------------------------------------------------
# PART 4: Installing vs. Loading Packages & Working Directory
# ------------------------------------------------------------------------------
# Install a package ONLY ONCE in the Console (never leave install.packages()
# uncommented in scripts you share with others):
# install.packages("tidyverse")

# Load the package in every new R session with library():
library(tidyverse)

# Check your current working directory (where R looks for and saves files)
getwd()
# Best practice: Use RStudio Projects (File -> New Project) so all data and
# scripts live in one folder with relative paths using forward slashes "/".


# ------------------------------------------------------------------------------
# PART 5: Exploring Built-In Datasets
# ------------------------------------------------------------------------------
# Preview a dataset (tibble) from ggplot2
mpg
glimpse(mpg)       # Compact overview of rows, columns, and data types
head(mpg, 5)       # First 5 rows
nrow(mpg)          # Number of rows (observations)
ncol(mpg)          # Number of columns (variables)
# View(mpg)        # Uncomment to open in RStudio's spreadsheet viewer


# ==============================================================================
# PART 6: PRACTICE EXERCISES (Try these yourself!)
# ==============================================================================

# Exercise 1 — Spot and Fix the Bugs
# Uncomment each block below, run it, read the error message, and fix the typo.

# 1a. Why does this fail?
# my_variable <- 10
# my_varıable

# 1b. Fix all three broken lines (requires library(tidyverse)):
# ggplot(dota = mpg) +
#   geom_point(mapping = aes(x = displ, y = hwy))
#
# fliter(mpg, cyl == 8)
# filter(diamond, carat > 3)

# 1c. Why does this ggplot command fail? (Hint: check where the "+" is placed)
# ggplot(data = mpg)
# + geom_point(mapping = aes(x = displ, y = hwy))


# Exercise 2 — Practice with Vectors & Summary Functions
# 1. Create a vector called `weekly_hours` with 7 numbers (include one NA).
# 2. Compute its sum and mean (ignoring the NA).
# 3. Use is.na() to check which entry is missing.


# Exercise 3 — Sequences
# 1. Create a sequence from 0 to 100 stepping by 10.
# 2. Create a sequence of exactly 6 evenly spaced numbers between 1 and 2.


# Exercise 4 — Explore a New Dataset & Make Your First Plot
# 1. Check how many rows and columns are in the built-in `mtcars` dataset.
# 2. Open the help page for `mpg` (?mpg) to see what the `drv` variable means.
# 3. Create a scatterplot of `hwy` (y-axis) vs. `cyl` (x-axis) using `mpg`.


# ==============================================================================
# PART 7: EXERCISE SOLUTIONS (Scroll down only after trying!)
# ==============================================================================

# --- Solution 1 ---
# 1a. The second line uses a dotless "ı" instead of "i":
my_variable <- 10
my_variable

# 1b. Fix spelling: `data` (not dota), `filter` (not fliter), `diamonds` (plural):
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy))

filter(mpg, cyl == 8)
filter(diamonds, carat > 3)

# 1c. In ggplot2, "+" must go at the END of the line, never the start:
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy))

# --- Solution 2 ---
weekly_hours <- c(2.0, 3.5, NA, 1.5, 4.0, 2.5, 3.0)
sum(weekly_hours, na.rm = TRUE)
mean(weekly_hours, na.rm = TRUE)
is.na(weekly_hours)

# --- Solution 3 ---
seq(0, 100, by = 10)
seq(1, 2, length.out = 6)

# --- Solution 4 ---
nrow(mtcars)   # 32 rows
ncol(mtcars)   # 11 columns
# ?mpg         # drv: f = front-wheel drive, r = rear-wheel drive, 4 = 4wd

ggplot(data = mpg) +
  geom_point(mapping = aes(x = cyl, y = hwy))

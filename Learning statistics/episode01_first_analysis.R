# =====================================================================
#  R for Absolute Beginners - Episode 1
#  Your First Statistical Analysis in R
# ---------------------------------------------------------------------
#  How to use this script:
#    1. Open it in RStudio (File > Open File...).
#    2. Put your cursor on a line and press Ctrl + Enter
#       (Cmd + Enter on a Mac) to run it.
#    3. Watch the answer appear in the Console (bottom-left pane).
#
#  Anything after a # is a COMMENT. R ignores it; it's a note for you.
#  Everything here uses base R: no packages to install.
# =====================================================================


# ---------------------------------------------------------------------
# PART 1: R as a calculator
# ---------------------------------------------------------------------

2 + 3          # addition       -> 5
10 - 4         # subtraction    -> 6
6 * 7          # multiplication -> 42
10 / 4         # division       -> 2.5
2 ^ 3          # power (2 cubed) -> 8
sqrt(16)       # square root    -> 4

# Save a value under a name with the arrow  <-  ("gets").
# Look at the Environment pane (top-right) after running this.
my_age <- 30
my_age         # typing the name prints the value
my_age + 5     # you can do maths with it

# c() "combines" several values into a VECTOR (a list of numbers).
test_scores <- c(72, 85, 90, 64, 78)
test_scores

# Your very first statistic: the average!
mean(test_scores)   # -> 77.8


# ---------------------------------------------------------------------
# PART 2: Meet the dataset (mtcars)
# ---------------------------------------------------------------------
# R comes with practice datasets. 'mtcars' describes 32 cars from
# the 1974 Motor Trend magazine.

head(mtcars)    # first 6 rows: each row = a car, each column = a variable
tail(mtcars, 10)
str(mtcars)     # structure: 32 observations (rows) of 11 variables (columns)
nrow(mtcars)    # number of rows    -> 32
ncol(mtcars)    # number of columns -> 11
names(mtcars)   # the column names

?mtcars         # opens the help page that explains every column
# Key columns we'll use:
#   mpg = miles per gallon (fuel efficiency)
#   cyl = number of cylinders (4, 6 or 8)
#   wt  = weight (in 1000s of pounds)
#   hp  = horsepower


# ---------------------------------------------------------------------
# PART 3: Descriptive statistics
# ---------------------------------------------------------------------
# The dollar sign $ picks ONE column out of a dataset.
mtcars$mpg

# Centre: where is the "typical" value?
mean(mtcars$mpg)     # average            -> about 20.09
median(mtcars$mpg)   # middle value       -> 19.2

# Spread: how different are the cars from each other?
sd(mtcars$mpg)       # standard deviation -> about 6.03
var(mtcars$mpg)      # variance (sd squared)
min(mtcars$mpg)      # lowest             -> 10.4
max(mtcars$mpg)      # highest            -> 33.9
range(mtcars$mpg)    # lowest and highest together

# The all-in-one shortcut: min, quartiles, median, mean, max
summary(mtcars$mpg)

# summary() on the WHOLE dataset summarises every column at once
summary(mtcars)

# Counting categories: how many cars have 4, 6 or 8 cylinders?
table(mtcars$cyl)    # -> 11 cars with 4, 7 with 6, 14 with 8

# Bonus: average mpg for each cylinder group
tapply(mtcars$mpg, mtcars$cyl, mean)

# Round long numbers to make them easier to read
round(mean(mtcars$mpg), 2)


# ---------------------------------------------------------------------
# PART 4: Your first plots (they appear in the Plots pane, bottom-right)
# ---------------------------------------------------------------------

# Histogram: how are mpg values distributed?
hist(mtcars$mpg,
     main = "Fuel efficiency of 32 cars",
     xlab = "Miles per gallon",
     col  = "steelblue")

# Boxplot: compare mpg across cylinder groups.
# Read  mpg ~ cyl  as "mpg BY cylinders".
boxplot(mpg ~ cyl, data = mtcars,
        main = "Fuel efficiency by number of cylinders",
        xlab = "Cylinders",
        ylab = "Miles per gallon",
        col  = "lightgreen")

# Scatter plot: is weight related to fuel efficiency?
plot(mtcars$wt, mtcars$mpg,
     main = "Heavier cars use more fuel",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles per gallon",
     pch  = 19,              # solid dots
     col  = "darkred")

# Correlation: one number for the strength of that relationship.
# Ranges from -1 to +1. Close to -1 = strong negative relationship.
cor(mtcars$wt, mtcars$mpg)   # -> about -0.87


# ---------------------------------------------------------------------
# HOMEWORK
# ---------------------------------------------------------------------
# Try the same steps on another built-in dataset: iris (150 flowers).
# 1. Look at it:              head(iris)
# 2. Average petal length:    mean(iris$Petal.Length)
# 3. Summary of everything:   summary(iris)
# 4. Boxplot by species:      boxplot(Petal.Length ~ Species, data = iris)
# Post your average petal length in the comments!

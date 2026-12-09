install.packages("brms")
library(brms)
# ==============================================
# This is script is for practicing bayesian statistics for the analysis of my research data
# ------------------------------------------------------------------------------------------
# Beginning with Wells dataset: 3,020 observations across 5 variables on household well-switching behavior in Araihazar upazila, Bangladesh
# Data on whether or not households in Bangladesh changed the wells that they were using
# Source: A. Gelman and J. Hill (2007) Data Analysis Using Regression and Multilevel/Hierarchical Models. Cambridge: Cambridge University Press.

?Wells
# 1. === Load the data 
library(carData)
data("Wells")

wl = Wells
head(wl)

# In the dataset, 'switch' represent whether household switched the from an unsafe well to another well: yes or no
# arsenic is the arsenic contamination
# distance denotes the metres or distance to the closest known safe well
# education represents years of education of the haed of the household 
# association: whether any members of the household participated in any community organizations = yesy or no

# 1. Pretend all 3,020 households represent the entire community's hidden truth (theta)
true_theta = mean(wl$switch == "yes")
cat("Hidden community truth (theta):", round(true_theta, 3), "\n")

# simualate fieldwork: say we randomly survey 100 households
set.seed(42)
survey_sample = wl[sample(nrow(wl), size = 100), ]
y = sum(survey_sample$switch == "yes") # number of HH that switched to safe wells
n = 100 # Total number of HHs interviewed

cat("The household data (y): ", y, "out of", n, "household switched\n")

# set up a grid of possible values for the theta (the true value in question) from 0 to 100%
library(tidyverse); library(dplyr); library(tibble)
theta_grid = seq(0,1, length.out = 1000)

# ======== PIECE B: Background knowledge  (Prior)
# Suppose prior field reports suggest roughly 30% to 70% of household switch
# A Beta (4, 4) distribution centres around 0.50 or 50% with gentle spread
prior = dbeta(theta_grid, shape1 = 4, shape2 = 4)

# -- PIECE y: Observed Data (Likelihood) -- 
# How likely is seeing 'y' switchers out of 'n' for each each possible theta?
likelihood = dbinom(x = y, size = n, prob = theta_grid)

# -- BAYES' THEORE: Combine B, and y to get posterior Uncertainty (updated uncertainty)
unstandardized_posterior = prior * likelihood
posterior = unstandardized_posterior / sum(unstandardized_posterior) # Normalizing constant to create 'c'

# -- 4. Plot all thrtee curves to see the uncertainty shrink!
plot(theta_grid, posterior / max(posterior), 
     type = "l", lwd = "3", col = "steelblue", 
     xlab = "Proportion of households switching wells (theta)", 
     ylab = "Relative Plausibility", 
     main = "Bayesian Updating: Households Well-Switching Survey (n = 100)")
lines(theta_grid, prior / max(prior), lwd = 2, lty = 2, col = "gray50")
lines(theta_grid, likelihood / max(likelihood), lwd = 2, lty = 3, col = "darkgreen")
abline(v = true_theta, col = "red", lwd = 2)

legend("topright", 
       legend = c("Posterior (Updated Uncertainty)", "Prior (Background B)", 
                  "Likelihood (Survey Data y)", "True Population Rate"), 
       col = c("steelblue", "gray50", "darkgreen", "red"), 
       lwd = c(3, 2, 2, 3), 
       lty = c(1, 2, 3, 1), 
       bty = "n")

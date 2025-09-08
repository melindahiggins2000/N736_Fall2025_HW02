# ==================================
# Homework 2 - Code to get started
# 
# Melinda Higgins, PhD
# dated 09/07/2025
# ==================================

# ==================================
# We'll be working with the
# file helpwide.RData 
# ==================================

library(tidyverse)
load("helpwide.RData")

# rename dataset for code examples
# remove helpwide, keep helpdat
helpdat <- helpwide
rm(helpwide)

# we will be making comparisons
# between people who said Yes or no
# to g1b Suicidal Thoughts in last 30d 
# (at baseline visit)

# ============================================.
# Let's review the baseline variables
# overall and by suicide YES/NO group
#
# add other variables for homework
# ============================================.

h1 <- helpdat %>%
  select(homeless, age, mcs, a15a, d1, 
         e2b, g1b, racegrp)

# get descriptive stats for a selection of vars
# using the summary() function
h1 %>%
  select(age, mcs, a15a, d1, e2b) %>%
  summary()

# get summary stats by group
# first for g1b=="no" (g1b NO)
# in SPSS and SAS g1b = 0 is "no"
# NOTE: class(helpdat$g1b) is a factor type
# see table(helpdat$g1b, useNA = "ifany")

h1 %>%
  select(g1b, age, mcs, a15a, d1, e2b) %>%
  filter(g1b == "no") %>%
  summary()

# next for g1b=="yes" (g1b YES)

h1 %>%
  select(g1b, age, mcs, a15a, d1, e2b) %>%
  filter(g1b == "yes") %>%
  summary()

# another option for getting output by GROUP variable
# 1st use split() base R function to split the dataset
# by the suicide (g1b) YES/NO variable into smaller datasets
# then use the map() function from purrr to "apply"
# the summary function to each of these split datasets
library(purrr)
h1 %>% 
  select(g1b, age, mcs, a15a, d1, e2b) %>%
  split(.$g1b) %>%
  purrr::map(summary)

# the code above should give you output
# for suicide YES(=1) or NO(=0)

# get more stats with pastecs::stat.desc()
# add variables as needed for homework
library(pastecs)
h1 %>%
  select(age, mcs, a15a, d1, e2b) %>%
  pastecs::stat.desc()

# or split by suicide yes and no
h1 %>%
  select(g1b, age, mcs, a15a, d1) %>%
  split(.$g1b) %>%
  purrr::map(stat.desc)

# other options are these packages and functions
# Hmisc::describe()
# psych::describe()
library(Hmisc)
h1 %>%
  select(age, mcs, d1, a15a, e2b) %>%
  Hmisc::describe()

# split by suicide group
h1 %>%
  select(g1b, age, mcs, a15a, d1) %>%
  split(.$g1b) %>%
  purrr::map(Hmisc::describe)

library(psych)
h1 %>%
  select(age, mcs, a15a, d1, e2b) %>%
  psych::describe()

# split by suicide group
h1 %>%
  select(g1b, age, mcs, a15a, d1) %>%
  split(.$g1b) %>%
  purrr::map(psych::describe)

# ==========================================
# ADD Code to check normality assumptions
# example for age
# base R code example
hist(h1$age, probability = T)
lines(density(h1$age), col=2)

# add QQ plot and reference line
qqnorm(h1$age)
qqline(h1$age)

# also with car package
# companion for applied regression
library(car)
car::qqPlot(h1$age)

# add shapiro-wilks normality test
# however, overly sensitive for larger
# sample sizes - look at QQ plots
shapiro.test(h1$age)

# WARNING NOTE: These tests are overly sensitive to
# small deviations from normality especially for larger
# sample sizes. These deviations for Age are small
# and the sample size here is large enough
# so the Central Limit Theorem applies.

# example for the d1 (How many times hospitalized 
# for medical problems (lifetime)) question
# base R code example
hist(h1$d1, probability = T)
lines(density(h1$d1), col=2)

# add QQ plot and reference line
qqnorm(h1$d1)
qqline(h1$d1)

# from car package
car::qqPlot(h1$d1)

# add shapiro-wilk normality test
shapiro.test(h1$d1)

# This one is highly skewed which is expected
# for these count based data

# ===================================
# side thought - get random sample of
# n=50 and recheck normality tests
# set random seed for reproducibility
# for random sample
set.seed(12345)

library(dplyr)
h1s <- h1 %>%
  slice_sample(n=50)

shapiro.test(h1s$age)
shapiro.test(h1s$d1)

# notice that age is much less significant
# barely non-normal
# but d1 is still very significantly non-normal

# ===================================

# get frequency tables for categorical vars
# add rest of variables for homework
table(h1$racegrp)

# while there are no missing data here
# it is good to include the option to show NAs
table(h1$racegrp,
      useNA = "ifany")

# can also use the CrossTable function
# from the gmodels package
# get frequencies and proportions
# by group and overall
# and get chi-square tests
# use the Pearson's Chi-square tests
# without the Yates continuity correction
#
# and you can also get the 
# Fisher's exact test if/as needed
library(gmodels)

gmodels::CrossTable(h1$racegrp, h1$g1b,
                    expected=TRUE,
                    prop.r=FALSE,
                    prop.t=FALSE,
                    prop.chisq=FALSE,
                    chisq=TRUE,
                    fisher=TRUE)

# you can change this to SPSS format to see
# percents instead of proportions
# **NOTE: This also gives a WARNING if the 
# expected counts are too low.**
gmodels::CrossTable(h1$racegrp, h1$g1b,
                    expected=TRUE,
                    prop.r=FALSE,
                    prop.t=FALSE,
                    prop.chisq=FALSE,
                    chisq=TRUE,
                    fisher=TRUE,
                    format = "SPSS")

# to get the Cohen's w (omega) or phi effect size
# Cramer's V can also be computed
# see help(phi, package = "effectsize")
library(effectsize)
table(h1$racegrp, h1$g1b) %>%
  effectsize::cohens_w() # better for 2-x-2 tables

# also look at gender by g1b 
tf <- table(helpdat$female, helpdat$g1b)

effectsize::phi(tf) # only for 2-x-2 tables

# or
table(h1$racegrp, h1$g1b) %>%
  effectsize::cramers_v() # better for bigger tables r-x-c

# turn off adjust=TRUE
# save output
tt <- table(h1$racegrp, h1$g1b) %>%
  effectsize::cramers_v(adjust = FALSE) 
# print with more digits
print(tt, digits = 4)

# compute from the chi-square test statistic
effectsize::chisq_to_cohens_w(
  chisq = 17.47008,
  n = 453,
  nrow = 4,
  ncol = 2
)

# set adjust to FALSE
effectsize::chisq_to_cramers_v(
  chisq = 17.47008,
  n = 453,
  nrow = 4,
  ncol = 2,
  adjust = FALSE
)

# Note: This isn't needed here, but there
# is an option to "adjust" for a small-sample
# bias - for smaller sample sizes use adjust=TRUE

effectsize::chisq_to_cramers_v(
  chisq = 17.47008,
  n = 453,
  nrow = 4,
  ncol = 2,
  adjust = TRUE
)


# run homogenity of variance tests
# for the t-tests to see if you need
# pooled or unpooled t-tests
# if Barlett's not significant - run pooled t.tests
# set var.equal=TRUE
# if Barlett's is significant - run unpooled t.tests
# set var.equal=FALSE
# run for rest of variables for homework
bartlett.test(age ~ g1b, data=h1)

# NOTE: Bartlett's test is highly sensitive
# especially for larger sample sizes

# note: The equal variance assumption
# is ok for age p=0.633, but another check
# is to look at the std dev for age suicide no 
# and the SD for yes and se they are not that different
# sd suicide NO no = 7.781
# sd for suicide YES = 7.509
# this ratio is 7.781/7.509 = 1.036 which is < 2
# alternatively compare the ratio of variance
# var for suicide no = 60.55718
# var for suicide yes = 56.38733
# this ratio is = 60.557/56.387 = 1.074 which is << 4
# so regardless of the p-value for Bartlett's test
# it is ok to use pooled t-test here for age

h1 %>%
  split(.$g1b) %>%
  purrr::map(~sd(.$age))

# $no
# [1] 7.781849
# 
# $yes
# [1] 7.50915

h1 %>%
  split(.$g1b) %>%
  purrr::map(~var(.$age))

# $no
# [1] 60.55718
# 
# $yes
# [1] 56.38733

# lets run pooled and unpooled and compare
# the p-values are nearly the same
t.test(age ~ g1b, 
       data = h1, var.equal=TRUE) # pooled
t.test(age ~ g1b, 
       data = h1, var.equal = FALSE) # unpooled

# get cohen's d - pooled t-test
library(effectsize)
effectsize::cohens_d(age ~ g1b,
                     pooled_sd = TRUE,
                     paired = FALSE,
                     data = h1)

# get cohen's d - unpooled t-test
effectsize::cohens_d(age ~ g1b,
                     pooled_sd = FALSE,
                     paired = FALSE,
                     data = h1)

# another option to get cohen's d - pooled
# equal variance assumed here
# rstatix includes interpretation
library(rstatix)
rstatix::cohens_d(age ~ g1b,
                  var.equal = TRUE,
                  data = h1)

# unpooled, unequal variance assumed here
rstatix::cohens_d(age ~ g1b,
                  var.equal = FALSE,
                  data = h1)

# another example with mcs
bartlett.test(mcs ~ g1b, data=h1)
t.test(mcs ~ g1b, h1, var.equal=TRUE)
effectsize::cohens_d(mcs ~ g1b,
                     pooled_sd = TRUE,
                     paired = FALSE,
                     data = h1)

# note Bartlett's test is significant
# p-value = 1.691e-07, so let's
# check ratio of SDs
sdbygroup <- h1 %>%
  split(.$g1b) %>%
  purrr::map(~sd(.$mcs))
sdbygroup[["no"]]/sdbygroup[["yes"]]

# ratio 13.291/8.764 = 1.517 < 2
# so this is ok - use pooled


# run Mann Whitney/Wilcoxon non-parametric tests
wilcox.test(d1 ~ g1b, h1)
wilcox.test(a15a ~ g1b, h1)

# get more digits for p-value if needed
wt <- wilcox.test(a15a ~ g1b, h1)
print(wt[["p.value"]], digits = 6)

# to get effect size for non-parametric 2-group test
# compute kendalls' tau-b
# need to convert g1b to numeric instead of factor

stats::cor.test(formula = ~ d1 + as.numeric(g1b),
                data = h1,
                method = "kendall")
stats::cor.test(formula = ~ a15a + as.numeric(g1b),
                data = h1,
                method = "kendall")

# for a15a, the Kendall's tau value is
# tau 
# 0.06024113 

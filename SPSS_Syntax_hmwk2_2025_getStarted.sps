* Encoding: UTF-8.
* ============================================.
* Homework 2 - SPSS SYNTAX to get started
*
* Melinda Higgins, PhD
* last updated 09/07/2025
* ============================================.

* ============================================.
* Open the HELP dataset
* helpmkh.sav 
* ============================================.

* ============================================.
* For HW2 we will compared people who did
* or did not have thoughts of suicide in
* the last 30 days at their baseline visit.
* 
* look at the responses to g1b.
* "Experienced serious thoughts of suicide (last 30 days) - Baseline".
* ============================================.

* ============================================.
* From Homework 1 - get summary stats for everyone
* Descriptive statistics for some of the variables
* Be sure to include the other variables here as well
* Get OVERALL stats
* ============================================.

FREQUENCIES VARIABLES=age mcs a15a d1 e2b g1b racegrp
  /NTILES=4
  /STATISTICS=STDDEV MINIMUM MAXIMUM MEAN
  /HISTOGRAM
  /ORDER=ANALYSIS.

* ============================================.
* Descriptive stats by YES/NO g1b
* SPLIT BY suicidal thoughts no vs yes
* ============================================.

SORT CASES  BY g1b.
SPLIT FILE LAYERED BY g1b.

FREQUENCIES VARIABLES=age mcs a15a d1 e2b racegrp
  /NTILES=4
  /STATISTICS=STDDEV MINIMUM MAXIMUM MEAN
  /HISTOGRAM
  /ORDER=ANALYSIS.

SPLIT FILE OFF.

* ============================================.
* T-tests to compare these normally distributed
* variables by suicidal thoughts no vs yes group (g1b)
* Example code for age and mcs
* add code for t-tests for the other variables
*
* Also ask for effect sizes
* ============================================.

T-TEST GROUPS=g1b(0 1)
  /MISSING=ANALYSIS
  /VARIABLES=age mcs
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

* ============================================.
* non-parametric Mann Whiteny tests for
* the non-normal/skewed variables by 
* suicidal thoughts no vs yes group (g1b)
* add code for the other non-normal skewed variables
* ============================================.

NPAR TESTS
  /M-W= a15a d1 BY g1b(0 1)
  /STATISTICS=DESCRIPTIVES QUARTILES
  /MISSING ANALYSIS.

* ============================================.
* Get Kendall's tau-b as the effect size
* for a non-parametric 2-group independent test
* see https://rcompanion.org/handbook/F_04.html
* ============================================.

NONPAR CORR
  /VARIABLES=g1b a15a d1
  /PRINT=KENDALL TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.

* ============================================.
* run chi-square tests for the categorical, dichotomous
* variables - check expected counts
* and report relative %'s within column
* i.e. %s within suicidal thoughts no vs yes group (g1b)
* add code to get crosstabs by 
* suicidal thoughts no vs yes group (g1b)
* for the other categorical variables
*
* adding the PHI option will get you the 
* "phi" or "Cohen's omega" effect size
* ============================================.

CROSSTABS
  /TABLES=female racegrp BY g1b
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT EXPECTED COLUMN 
  /COUNT ROUND CELL.

* if you need exact statistics 
* when 20% or more cells have
* expected counts < 5
* add /METHOD=EXACT TIMER(5) in SPSS.

CROSSTABS
  /TABLES=female racegrp BY g1b
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT EXPECTED COLUMN 
  /COUNT ROUND CELL
  /METHOD=EXACT TIMER(5).



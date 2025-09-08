* ==================================
  load the helpmkh.sas7bdat

  HOMEWORK 2 - SAS CODE
  to get started

  last updated 09/07/2025
* ===================================;

* apply formats
* REMEMBER to change the directory as needed;

libname library 'C:\EMORY-SON\NRSG736_previousStatsSPSScourse\Fall2025\Homeworks\hw_01_02_table1';

proc format library = library ;
   value TREAT
      0 = 'usual care'  
      1 = 'HELP clinic' ;
   value FEMALE
      0 = 'Male'  
      1 = 'Female' ;
   value HOMELESS
      0 = 'no'  
      1 = 'yes' ;
   value G1B
      0 = 'no'  
      1 = 'yes' ;
   value F1A
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1B
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1C
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1D
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1E
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1F
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1G
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1H
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1I
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1J
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1K
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1L
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1M
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1N
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1O
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1P
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1Q
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1R
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1S
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value F1T
      0 = 'Not at all or less than 1 day'  
      1 = '1-2 days'  
      2 = '3-4 days'  
      3 = '5-7 days or nearly every day for 2 weeks' ;
   value SATREAT
      0 = 'no'  
      1 = 'yes' ;
   value DRINKSTATUS
      0 = 'no'  
      1 = 'yes' ;
   value ANYSUBSTATUS
      0 = 'no'  
      1 = 'yes' ;
   value LINKSTATUS
      0 = 'no'  
      1 = 'yes' ;

proc datasets library = library;
modify helpmkh / correctencoding="WLATIN1";
   format     treat TREAT.;
   format    female FEMALE.;
   format  homeless HOMELESS.;
   format       g1b G1B.;
   format       f1a F1A.;
   format       f1b F1B.;
   format       f1c F1C.;
   format       f1d F1D.;
   format       f1e F1E.;
   format       f1f F1F.;
   format       f1g F1G.;
   format       f1h F1H.;
   format       f1i F1I.;
   format       f1j F1J.;
   format       f1k F1K.;
   format       f1l F1L.;
   format       f1m F1M.;
   format       f1n F1N.;
   format       f1o F1O.;
   format       f1p F1P.;
   format       f1q F1Q.;
   format       f1r F1R.;
   format       f1s F1S.;
   format       f1t F1T.;
   format   satreat SATREAT.;
   format drinkstatus DRINKSTATUS.;
   format anysubstatus ANYSUBSTATUS.;
   format linkstatus LINKSTATUS.;
quit;

* make a copy to WORK;

data helpmkh;
  set library.helpmkh;
  run;

* check data read in ok;
proc contents data=helpmkh; run;

* run proc univariate to get descriptive stats
  and check the normality assumptions of the
  following numeric/continuous vars
  - add other variables for rest of homework;

proc univariate data=helpmkh plots;
  var age mcs cesd a15a d1 e2b;
  run;

* you can also use proc means
  here is an example for descriptive stats
  for age and mcs;

proc means data=helpmkh n min max mean std;
  var age mcs;
  run;

* and for
  non-parametric stats next
  - add other non-normal vars for homework;

proc means data=helpmkh n min max median q1 q3;
  var a15a d1 e2b;
  run;

* get frequencies for categorical variables
  - add other variables for homework;

proc freq data=helpmkh;
  tables g1b racegrp;
  run;

* use proc means to get summary stats by 
  suicide thughts last 30d at baseline visit (g1b)
  parametric stats first
  - add other variables as needed for homework;

proc means data=helpmkh n min max mean std;
  class g1b;
  var age mcs;
  run;

* non-parametric stats next by 
  suicide thughts last 30d at baseline visit (g1b)
  - add other non-normal vars for homework;

proc means data=helpmkh n min max median q1 q3;
  class g1b;
  var a15a d1;
  run;

* run t-tests for the parametric vars
  - add other normally distributed vars for homework;
* and see https://www.psychometrica.de/effect_size.html
  to compute the effect size cohen's d;

proc ttest data=helpmkh;
  class g1b;
  var age mcs;
  run;

* See Output Window:
  You can also compute Cohen's d from DIFF(1-2) statistics
  For example the age difference mean = 0.9627, with a 
  standard deviation of these differences = 7.7066, so
  Cohen's d = 0.9627/7.7066 = 0.125

  Note: for Age the "folder F" p=.6486, plus the sample size
  here is a large enough to ignore this p-value which is 
  overly sensitive to small deviations. Also, the ratio of the 
  SDs of each group = 7.7818/7.5091 = 1.036 which is << 2.

  But, If the equal variance assumption is not met, use an online calculator
  such as https://www.psychometrica.de/effect_size.html
  see item #2 - type in the means, SDs and n's
  Using this form, I stil got d=0.125;

* ========================================================;
* run Mann Whitney tests for the non-parametric vars
  - add other non-normal vars for homework;

proc npar1way data=helpmkh wilcoxon;
  class g1b;
  var a15a d1;
  run;

* compute Kendall's tau-b using PROC CORR;

proc corr data=helpmkh kendall;
   var g1b;
   with a15a d1;
run;

* run chi-square tests for the categorical vars
  racegrp
  and get the column % within 
  suicide thughts last 30d at baseline visit (g1b)
  - add other categorical vars for homework;
* pull phi coefficient for effect size
  phi is the same as Cohen's omega w;

proc freq data=helpmkh;
  table racegrp*g1b / chisq fisher expected norow nopercent;
  run;

proc freq data=helpmkh;
  table female*g1b / chisq fisher expected norow nopercent;
  run;

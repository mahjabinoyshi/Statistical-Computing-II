/* ========================================================================= */
/* ======================== PART 1: EXAM SET 1 ============================= */
/* ========================================================================= */
/* Assuming the dataset for Exam 1 is loaded into SAS as 'examdata'          */

/* ------------------------------------------------------------------------- */
/* 1(a) Males and females percentages and cumulative frequency               */
/* ------------------------------------------------------------------------- */
title "1(a) Frequency, Percentages, and Cumulative Frequency for Sex";
proc freq data=examdata;
    tables Sex / list missing;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(b) Bar diagram for Location and Pie chart for Occupation                */
/* ------------------------------------------------------------------------- */
title "1(b) Bar Diagram for Location";
proc sgplot data=examdata;
    vbar Location / stat=freq categoryorder=respdesc fillattrs=(color=steelblue);
run;
title;

title "1(b) Pie Chart for Occupation";
proc gchart data=examdata;
    pie Occupation / percent=inside value=none slice=arrow;
run;
quit;
title;

/* ------------------------------------------------------------------------- */
/* 1(c)(i) Categorize Age and create a Boxplot of DBIS by Age_cat            */
/* ------------------------------------------------------------------------- */
data examdata;
    set examdata;
    length Age_cat $10;
    if Age < 18 then Age_cat = "Child";
    else if Age < 40 then Age_cat = "Youth";
    else if Age < 60 then Age_cat = "Mid Age";
    else Age_cat = "Elderly";
run;

title "1(c)(i) Boxplot of DBIS by Age Categories";
proc sgplot data=examdata;
    vbox DBIS / category=Age_cat;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(c)(ii) Mean, variance, and coefficient of variation of GAS by Sex       */
/* ------------------------------------------------------------------------- */
title "1(c)(ii) Summary Statistics of GAS by Sex";
proc means data=examdata mean var cv;
    class Sex;
    var GAS;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(d) [Labeled 1(c) in PDF] Subset data and descriptive statistics         */
/* ------------------------------------------------------------------------- */
data examdata_sub;
    set examdata;
    where Age > 20 and Diabetes = "No";
run;

title "1(d) Descriptive Statistics and Normality Test for Age and ADS";
proc univariate data=examdata_sub normal;
    var Age ADS;
    histogram Age ADS / normal;
run;
title;
/* Interpretation Note: The Shapiro-Wilk test (p-value) from PROC UNIVARIATE 
   will justify whether to use mean/std (if normal) or median/IQR (if non-normal). */

/* ------------------------------------------------------------------------- */
/* 2(a)(i) Test whether average ADS is greater than 2                        */
/* ------------------------------------------------------------------------- */
title "2(a)(i) One-Sample T-Test for Average ADS > 2";
proc ttest data=examdata h0=2 sides=u;
    var ADS;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(a)(ii) Test whether average VAS significantly differs by Sex            */
/* ------------------------------------------------------------------------- */
title "2(a)(ii) Independent Two-Sample T-Test for VAS by Sex";
proc ttest data=examdata;
    class Sex;
    var VAS;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(b) ANOVA for GAS among Locations with Multiple Comparisons              */
/* ------------------------------------------------------------------------- */
title "2(b) One-Way ANOVA for GAS by Location with Tukey Adjustment";
proc glm data=examdata;
    class Location;
    model GAS = Location;
    lsmeans Location / pdiff=tukey adjust=tukey;
run;
quit;
title;

/* ------------------------------------------------------------------------- */
/* 2(c) Association between Occupation and CVD                               */
/* ------------------------------------------------------------------------- */
title "2(c) Chi-Square Test of Independence: Occupation and CVD";
proc freq data=examdata;
    tables Occupation * CVD / chisq expected;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(a) Correlation matrix and Scatter Diagram                               */
/* ------------------------------------------------------------------------- */
title "3(a) Correlation Matrix of Age, GAS, and VAS";
proc corr data=examdata;
    var Age GAS VAS;
run;
title;

title "3(a) Scatter Diagram between Age and DBIS";
proc sgplot data=examdata;
    scatter x=Age y=DBIS;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(b) Model building / Variable selection for VAS                          */
/* ------------------------------------------------------------------------- */
title "3(b) Stepwise Regression Model Building for VAS";
proc glmselect data=examdata;
    class Sex Location Occupation CVD Diabetes;
    model VAS = Age Sex Location Occupation DBIS GAS DI ADS CVD Diabetes 
          / selection=stepwise select=sbc showpvalues;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(c) Model Adequacy Checking for the Final VAS Model                      */
/* ------------------------------------------------------------------------- */
title "3(c) Model Adequacy Checking (Residual Analysis)";
/* Assuming Age, DBIS, and GAS were selected; modify variables as needed */
proc reg data=examdata plots(only)=(QQ ResidualByPredicted);
    model VAS = Age DBIS GAS / spec; /* SPEC performs White's test for heteroscedasticity */
run;
quit;
title;



/* ========================================================================= */
/* ======================== PART 2: EXAM SET 2 ============================= */
/* ========================================================================= */
/* Assuming the population is 'main_data' and the sample is 'exam_data'      */

/* ------------------------------------------------------------------------- */
/* 1(a)(i) Display structure and frequency table for Gender                  */
/* ------------------------------------------------------------------------- */
title "1(a)(i) Structure of exam_data";
proc contents data=exam_data;
run;
title;

title "1(a)(i) Frequency Table for Gender";
proc freq data=exam_data;
    tables Gender;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(a)(ii) Bar diagram for Diet Type and Pie Chart for Sleep Quality        */
/* ------------------------------------------------------------------------- */
title "1(a)(ii) Bar Diagram for Diet Type";
proc sgplot data=exam_data;
    vbar Diet_type;
run;
title;

title "1(a)(ii) Pie Chart for Sleep Quality";
proc gchart data=exam_data;
    pie Sleep_quality / percent=inside slice=arrow;
run;
quit;
title;

/* ------------------------------------------------------------------------- */
/* 1(b)(i) Summary statistics for Physical Activity and Stress Level         */
/* ------------------------------------------------------------------------- */
title "1(b)(i) Summary Statistics for Physical Activity and Stress Level";
proc means data=exam_data n mean median std min max q1 q3;
    var Physical_activity Stress_level;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(b)(ii) Histogram of Height with Normal curve                            */
/* ------------------------------------------------------------------------- */
title "1(b)(ii) Histogram of Height with Frequency Curve";
proc sgplot data=exam_data;
    histogram Height;
    density Height / type=normal lineattrs=(color=red pattern=solid);
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(b)(iii) Normal probability plot of Vitamin D Level                      */
/* ------------------------------------------------------------------------- */
title "1(b)(iii) Normal QQ Plot for Vitamin D Level";
proc univariate data=exam_data noprint;
    qqplot Vitamin_D_level / normal(mu=est sigma=est);
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(c)(i) Create 'Diabetes Status' factor & Boxplot of Heart Rate           */
/* ------------------------------------------------------------------------- */
data exam_data;
    set exam_data;
    length Diabetes_Status $15;
    if Glucose_level < 100 then Diabetes_Status = 'Normal';
    else if Glucose_level <= 125 then Diabetes_Status = 'Prediabetes';
    else Diabetes_Status = 'Diabetes';
run;

title "1(c)(i) Boxplot of Heart Rate by Diabetes Status";
proc sgplot data=exam_data;
    vbox Heart_rate / category=Diabetes_Status;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(c)(ii) Quartiles and Coefficient of Variation of Stress Level           */
/* ------------------------------------------------------------------------- */
title "1(c)(ii) Quartiles and CV of Stress Level by Sleep Quality";
proc means data=exam_data q1 median q3 cv;
    class Sleep_quality;
    var Stress_level;
run;
title;

/* ------------------------------------------------------------------------- */
/* 1(d) Descriptive stats for specific subgroup                              */
/* ------------------------------------------------------------------------- */
title "1(d) Descriptive Statistics of Stress Level for Specific Subgroup";
proc means data=exam_data n mean std min max;
    where Diet_type = 'Vegetarian' 
      and Sleep_quality = 'Good' 
      and Weight = 70 
      and Physical_activity > 140;
    var Stress_level;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(a)(i) Test whether average Work Hours are less than 40                  */
/* ------------------------------------------------------------------------- */
title "2(a)(i) One-Sample T-Test for Work Hours < 40";
proc ttest data=exam_data h0=40 sides=l;
    var Work_hours;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(a)(ii) Average Vitamin D Level difference between "Poor" and "Others"   */
/* ------------------------------------------------------------------------- */
data exam_data;
    set exam_data;
    if Sleep_quality = 'Poor' then Sleep_group = 'Poor';
    else Sleep_group = 'Others';
run;

title "2(a)(ii) T-Test of Vitamin D Level between Poor and Others";
proc ttest data=exam_data;
    class Sleep_group;
    var Vitamin_D_level;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(b) Binary Employment variable and proportion testing                    */
/* ------------------------------------------------------------------------- */
data exam_data;
    set exam_data;
    if Employment_status = 'Employed' then Binary_Employment = 'Employed';
    else Binary_Employment = 'Other';
run;

title "2(b) Test of Equal Proportions of Employment between Gender";
proc freq data=exam_data;
    tables Gender * Binary_Employment / chisq riskdiff;
run;
title;

/* ------------------------------------------------------------------------- */
/* 2(c) ANOVA for Waist Circumference by Diet Type                           */
/* ------------------------------------------------------------------------- */
title "2(c) ANOVA & Pairwise Comparisons for Waist Circumference by Diet Type";
proc glm data=exam_data;
    class Diet_type;
    model Waist_circumference = Diet_type;
    lsmeans Diet_type / pdiff=tukey adjust=tukey;
run;
quit;
title;

/* ------------------------------------------------------------------------- */
/* 2(d) Contingency table & Association test for Emp Status and Diet Type    */
/* ------------------------------------------------------------------------- */
title "2(d) Association between Employment Status and Diet Type";
proc freq data=exam_data;
    tables Employment_status * Diet_type / chisq expected;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(a) Correlation Matrix and Scatter Plot (Weight vs Glucose Level)        */
/* ------------------------------------------------------------------------- */
title "3(a) Correlation Matrix of Numerical Variables";
proc corr data=exam_data;
    var Height Weight Waist_circumference Heart_rate Glucose_level 
        Physical_activity Work_hours Stress_level Vitamin_D_level;
run;
title;

title "3(a) Scatter Plot and Regression Line: Glucose Level vs Weight";
proc sgplot data=exam_data;
    scatter x=Weight y=Glucose_level;
    reg x=Weight y=Glucose_level;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(b)(i) Regression Model Building/Variable Selection for Glucose Level    */
/* ------------------------------------------------------------------------- */
title "3(b)(i) Variable Selection for Glucose Level";
proc glmselect data=exam_data outdesign=ModelDesign;
    class Gender Diet_type Sleep_quality Employment_status;
    model Glucose_level = Gender Diet_type Sleep_quality Employment_status 
          Height Weight Waist_circumference Heart_rate Physical_activity 
          Work_hours Stress_level Vitamin_D_level 
          / selection=stepwise select=sbc showpvalues;
    store out=GlucoseModel; /* Stores the model for future prediction */
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(b)(ii) Predict Glucose Level using a Sample of size 10 from main_data   */
/* ------------------------------------------------------------------------- */
title "3(b)(ii) Extracting Sample of Size 10 from main_data";
proc surveyselect data=main_data out=sample_10 method=srs sampsize=10 seed=98765;
run;

title "3(b)(ii) Predicting Glucose Level for the Sample of 10";
proc plm restore=GlucoseModel;
    score data=sample_10 out=sample_predictions predicted=Predicted_Glucose;
run;

proc print data=sample_predictions;
    var Gender Diet_type Weight Predicted_Glucose;
run;
title;

/* ------------------------------------------------------------------------- */
/* 3(b)(iii) Model Adequacy Checking                                         */
/* ------------------------------------------------------------------------- */
title "3(b)(iii) Model Adequacy Checking (Residuals & Diagnostics)";
/* This uses PROC REG to test heteroscedasticity, normality, and plot residuals. 
   Note: Replace the variables in the MODEL statement with the final subset 
   identified in 3(b)(i) if known */
proc reg data=exam_data plots(only)=(QQ ResidualByPredicted ResidualHistogram);
    model Glucose_level = Weight Waist_circumference Stress_level / spec; 
run;
quit;
title;

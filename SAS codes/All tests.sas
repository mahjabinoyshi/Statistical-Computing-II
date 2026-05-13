/*1. One-Sample
Parametric
H₀: μ = μ₀
Test: One-sample t-test (PROC TTEST)
Non-parametric
H₀: median = μ₀
Test: Sign test / Wilcoxon signed-rank (PROC UNIVARIATE)
2. Two-Sample (Independent)
Parametric
H₀: μ₁ = μ₂
Test: Independent two-sample t-test (PROC TTEST)
Non-parametric
H₀: distributions same / median₁ = median₂
Test: Wilcoxon rank-sum / Mann–Whitney (PROC NPAR1WAY)
3. Paired (Related samples)
Parametric
H₀: μd = 0
Test: Paired t-test (PROC TTEST)
Non-parametric
H₀: median(d) = 0
Test: Wilcoxon signed-rank (PROC UNIVARIATE / NPAR1WAY)
4. More than 2 Groups
Parametric
H₀: μ₁ = μ₂ = μ₃ = …
Test: One-way ANOVA (PROC ANOVA / GLM)
Non-parametric
H₀: distributions same
Test: Kruskal–Wallis test (PROC NPAR1WAY)*/
/*. Print Procedure - General Form*/


PROC PRINT DATA=input_data_set <options>;
    <optional SAS statements>;
RUN;

/*
PROC PRINT DATA=input_data_set <options>;
1.Prints a dataset (placeholder name: input_data_set) with optional settings (like obs=, noobs, var, etc.)
<optional SAS statements>;
2.Represents extra instructions (e.g., var, format, where) — not real syntax
RUN;
3.Executes the procedure

/*PROC PLOT*/
PROC PLOT DATA=input_data_set;
    PLOT vertical_variable * horizontal_variable / <options>;
RUN;
/*PROC PLOT DATA=input_data_set;
1.Uses a dataset to create a graphical plot
PLOT vertical_variable * horizontal_variable;
2.Draws a scatter-type plot
left side = Y-axis (vertical variable)
right side = X-axis (horizontal variable)
/ <options>
3.Optional settings (e.g., labels, symbols, interpolation)
RUN;
4.Executes the plot */
/*Plot Procedure - Customizing Points and Overlays */

PLOT vertical_variable * horizontal_variable = '*';
PLOT vertical_variable * horizontal_variable = third_variable;
PLOT vertical_variable1 * horizontal_variable = '2' vertical_variable2 * horizontal_variable = '1' / OVERLAY;

/*Univariate Procedure - General Form*/
PROC UNIVARIATE DATA=input_data_set <options>;
    VAR variable1 variable2 variable3;
RUN;

/*Step-by-step meaning
PROC UNIVARIATE DATA=input_data_set <options>;
1.Runs a descriptive statistics procedure on the dataset (options may control output like plots, normality tests, etc.)
VAR variable1 variable2 variable3;
2.Specifies which variables to analyze
RUN;
3.Executes the procedure
What it produces (typically):
Mean, median, mode
Variance, standard deviation
Minimum, maximum
Skewness, kurtosis
Normality tests (e.g., Shapiro-Wilk)
Histograms / boxplots (if options enabled) */

/*Means Procedure - General Form*/
PROC MEANS DATA=input_data_set options;
    <Optional SAS statements>;
RUN;
/*Mean
Count (N)
Standard deviation
Minimum and maximum
Median (if requested)*/

/*FREQ Procedure - General Form*/
PROC FREQ DATA=input_data_set;
/*
Runs frequency analysis on the dataset
TABLE variable1 * variable2 * variable3;
Produces a multi-way (3-way) cross-tabulation
Shows how values of the three variables occur together
/ <options>
Optional settings like:
nopercent → removes percentages
nocum → removes cumulative frequency
list → displays output in list format
RUN; */
Executes the procedure
/*One-Sample T-test - Data Input*/
DATA SAL;
    INPUT SAL @@;
    DATALINES;
0.593 0.142 0.329 0.691 0.231 0.793 0.519 0.392 0.418
;
RUN;
title 'One-Sample t Test';
PROC TTEST DATA = SAL H0=0.3 SIDES=U ALPHA=0.05;
    VAR SAL; /*sal variable assume to be normal*/
RUN;
title;
/*N = 9 → small sample size
Mean = 0.4564 → sample average SAL
Std Dev = 0.2128 → variability in data
t = 2.21 → test statistic
p-value = 0.0293
Decision
Since p-value (0.0293) < 0.05
Reject H₀
Conclusion

The mean of SAL is statistically significantly different from the hypothesized value (usually 0 or given μ₀).*/

/*Two Independent Samples T-test - Data Preparation*/
PROC SORT DATA = MIDWEST; 
    BY STATE; 
RUN;

DATA MIDWEST2;
    SET MIDWEST;
    IF state = 'OH' OR state = 'MI';
    KEEP STATE PERCOLLEGE;
RUN;
/*DATA MIDWEST2; SET MIDWEST;
Creates new dataset MIDWEST2 from MIDWEST
IF state = 'OH' OR state = 'MI';
Keeps only rows where state is:
Ohio (OH)
Michigan (MI)
KEEP STATE PERCOLLEGE;
#Keeps only two variables:
STATE
PERCOLLEGE*/

/*Two Independent Samples T-test - PROC UNIVARIATE*/
SAS
PROC UNIVARIATE DATA = MIDWEST2;
    BY STATE;
    VAR PERCOLLEGE;
    HISTOGRAM;
RUN;
/*PROC UNIVARIATE DATA = MIDWEST2;

Runs univariate statistical analysis (summary + distribution) on the dataset MIDWEST2.

BY STATE;

Splits the analysis separately for each STATE (e.g., OH, MI).
This is what makes it suitable for comparing two groups (like a two-sample comparison).

VAR PERCOLLEGE;

Specifies the variable to analyze: PERCOLLEGE (percentage of college-educated people).

HISTOGRAM;

Generates a histogram for each state, showing the distribution of PERCOLLEGE.

RUN;

Executes the procedure.*/

/*Two Independent Samples T-test - PROC TTEST*/
/* PERFORM THE T-TEST */
TITLE 'TWO SAMPLE T-TEST';
PROC TTEST DATA=MIDWEST2;
    CLASS state; /* DEFINES THE GROUPING VARIABLE */
    VAR PERCOLLEGE; /* variable whose means will be compared*/
RUN;
TITLE;
/*TITLE 'TWO SAMPLE T-TEST';

Sets the output title to “TWO SAMPLE T-TEST” in results.

PROC TTEST DATA=MIDWEST2;

Runs a two-sample t-test procedure on dataset MIDWEST2 to compare group means.

CLASS state;

Defines the grouping variable (independent variable) → STATE (e.g., OH vs MI).
This tells SAS to compare two independent groups.*/

/* MANN-WHITNEY U TEST; */
TITLE 'Non-parametric Mann-Whitney U tets';
PROC NPAR1WAY DATA = MIDWEST2;
    CLASS STATE; /* DEFINES THE GROUPING VARIABLE */
    VAR PERCOLLEGE; /* VARIABLE WHOSE MEANS WILL BE COMPARED */
RUN;
TITLE;
/*

Comment line → ignored by SAS. Indicates the test used: Mann–Whitney U (non-parametric alternative to t-test).

TITLE 'Non-parametric Mann-Whitney U tets';

Sets output title. (Note: “tets” is a typo → should be test)

PROC NPAR1WAY DATA = MIDWEST2;

Runs a non-parametric one-way analysis procedure.*/
/*Paired T-test - Data Input*/

DATA WEIGHT;
    INPUT WBEFORE WAFTER;
    DATALINES;
200 185
175 154
188 176
198 193
197 198
310 275
245 224
202 188
;
RUN;
Here is the complete transcription of all the SAS code blocks found in the provided document, organized with proper titles. Formatting artifacts from the original text (such as stray mathematical symbols in the code) have been corrected for proper SAS syntax.  1. Print Procedure - General FormSASPROC PRINT DATA=input_data_set <options>;
    <optional SAS statements>;
RUN;
2. Print Procedure - Optional SAS StatementsSASBY variable1 variable2 variable3;
ID variable1 variable2 variable3;
SUM variable1 variable2 variable3;
VAR variable1 variable2 variable3;
3. Plot Procedure - General FormSASPROC PLOT DATA=input_data_set;
    PLOT vertical_variable * horizontal_variable / <options>;
RUN;
4. Plot Procedure - Customizing Points and OverlaysSASPLOT vertical_variable * horizontal_variable = '*';
PLOT vertical_variable * horizontal_variable = third_variable;
PLOT vertical_variable1 * horizontal_variable = '2' vertical_variable2 * horizontal_variable = '1' / OVERLAY;
5. Univariate Procedure - General FormSASPROC UNIVARIATE DATA=input_data_set <options>;
    VAR variable1 variable2 variable3;
RUN;
6. Means Procedure - General FormSASPROC MEANS DATA=input_data_set options;
    <Optional SAS statements>;
RUN;
7. FREQ Procedure - General FormSASPROC FREQ DATA=input_data_set;
    TABLE variable1 * variable2 * variable3 / <options>;
RUN;
8. FREQ Procedure - Categorical Data Analysis General FormSASPROC FREQ DATA=input_data_set;
    TABLE variable1 * variable2 / <options>;
RUN;
9. One-Sample T-test - Data InputSASDATA SAL;
    INPUT SAL @@;
    DATALINES;
0.593 0.142 0.329 0.691 0.231 0.793 0.519 0.392 0.418
;
RUN;
10. One-Sample T-test - ProcedureSAStitle 'One-Sample t Test';
PROC TTEST DATA = SAL H0=0.3 SIDES=U ALPHA=0.05;
    VAR SAL; /*sal variable assume to be normal*/
RUN;
title;
11. Two Independent Samples T-test - Data PreparationSASPROC SORT DATA = MIDWEST; 
    BY STATE; 
RUN;

DATA MIDWEST2;
    SET MIDWEST;
    IF state = 'OH' OR state = 'MI';
    KEEP STATE PERCOLLEGE;
RUN;
12. Two Independent Samples T-test - PROC UNIVARIATESASPROC UNIVARIATE DATA = MIDWEST2;
    BY STATE;
    VAR PERCOLLEGE;
    HISTOGRAM;
RUN;
13. Two Independent Samples T-test - PROC TTESTSAS/* PERFORM THE T-TEST */
TITLE 'TWO SAMPLE T-TEST';
PROC TTEST DATA=MIDWEST2;
    CLASS state; /* DEFINES THE GROUPING VARIABLE */
    VAR PERCOLLEGE; /* variable whose means will be compared*/
RUN;
TITLE;
14. Mann-Whitney U Test (Non-parametric)SAS/* MANN-WHITNEY U TEST; */
TITLE 'Non-parametric Mann-Whitney U tets';
PROC NPAR1WAY DATA = MIDWEST2;
    CLASS STATE; /* DEFINES THE GROUPING VARIABLE */
    VAR PERCOLLEGE; /* VARIABLE WHOSE MEANS WILL BE COMPARED */
RUN;
TITLE;
15. Paired T-test - Data InputSASDATA WEIGHT;
    INPUT WBEFORE WAFTER;
    DATALINES;
200 185
175 154
188 176
198 193
197 198
310 275
245 224
202 188
;
RUN;
/*16. Paired T-test - Procedure with ODS GraphicsSASTITLE 'PAIRED T-TEST EXAMPLE';*/
ODS GRAPHICS ON;
PROC TTEST DATA = WEIGHT;
    PAIRED WBEFORE*WAFTER;
RUN;
ODS GRAPHICS OFF;
TITLE;
/*Runs a paired t-test comparing WBEFORE vs WAFTER in dataset WEIGHT and enables ODS graphics to display diagnostic plots (e.g., differences distribution, confidence intervals) for the test.*/
*Paired T-test - Alternative Statements
/*TO GET ALL PAIRED TESTS*/
PROC UNIVARIATE DATA=WEIGHT;
    VAR DIFF;
RUN;

/*TO GET JUST PAIRED TTEST*/
PROC TTEST DATA=WEIGHT;
    VAR DIFF;
RUN;

/*TO GET PAIRED TTEST, ALTERNATIVELY*/
PROC TTEST DATA=WEIGHT;
    PAIRED WBEFORE*WAFTER;
RUN;
/*PROC UNIVARIATE with DIFF
→ Analyzes the difference (WBEFORE − WAFTER) to test if mean difference = 0 (manual paired test idea).
PROC TTEST with VAR DIFF
→ Directly performs a t-test on the difference variable.
PROC TTEST with PAIRED WBEFORE*WAFTER
→ Standard paired t-test; SAS automatically computes differences and tests them.*/
*Paired Samples Wilcoxon Test (Non-parametric)
SAS
/*TO GET ALL PAIRED TESTS*/
DATA WEIGHT2;
    SET WEIGHT;
    DIFF = WBEFORE-WAFTER;
RUN;

TITLE 'Nonparametric Test for 2 related samples';
PROC UNIVARIATE DATA=WEIGHT2;
    VAR DIFF;
RUN;
TITLE;

*/Creates a new variable DIFF = WBEFORE − WAFTER, then runs PROC UNIVARIATE to analyze this difference for a nonparametric test of two related (paired) samples, mainly to check if the median/center of differences is significantly different from 0.*/
*19. CORR Procedure - General Form

PROC CORR DATA=input_data_set <options>;
    VAR Variable1 Variable2;
    With Variable3;
RUN;
*Interpretation: This outlines the fundamental syntax for calculating correlation coefficients. The VAR statement lists the primary variables to analyze, and the optional WITH statement calculates correlations between VAR variables and WITH variables.

*20. CORR Procedure - Data Import from R (Comments)

/*setwd("F:/R_course_STA356")*/
/*load(file = "charmcirc.rda")*/
/*library(foreign)*/
/*write.foreign (dat2, "charmcirc.txt", "charmcirc.sas", package="SAS")*/
Interpretation: These are commented-out R programming commands serving as reference notes. They document how the original dataset was exported from R into a format readable by SAS using the foreign package.

/*21. CORR Procedure - Simple Correlation*/

PROC CORR DATA = CHARMCIRC NOMISS;
    VAR ORANGEAVERAGE PURPLEAVERAGE;
RUN;
Interpretation: Calculates the standard Pearson correlation coefficient between two specific variables (ORANGEAVERAGE and PURPLEAVERAGE). The NOMISS option ensures that any rows containing missing data are completely excluded from the calculation.

/*22. CORR Procedure - Correlation Matrix with Multiple Statistics*/
PROC CORR DATA = CHARMCIRC PEARSON SPEARMAN KENDALL HOEFFDING NOMISS;
    VAR ORANGEAVERAGE PURPLEAVERAGE GREENAVERAGE BANNERAVERAGE;
RUN;
Interpretation: Generates a comprehensive correlation matrix for four variables. Instead of just the default Pearson correlation, it simultaneously calculates Spearman, Kendall, and Hoeffding statistics to check for non-parametric and non-linear relationships.

/*23. CORR Procedure - Scatter Plot Matrix (SGSCATTER)*/

PROC SGSCATTER DATA=CHARMCIRC;
    MATRIX ORANGEAVERAGE PURPLEAVERAGE GREENAVERAGE BANNERAVERAGE 
    / DIAGONAL = (HISTOGRAM NORMAL);
RUN;
Interpretation: Creates a grid of scatter plots (a matrix) to visually explore the relationships between all pairs of the four specified variables. It adds histograms with overlaid normal curves along the diagonal to display the distribution of each individual variable.

/*24. CORR Procedure - Importing Bodyfat CSV Data/*

SAS
PROC IMPORT DATAFILE = 'C:\Users\Romel\STA-356 SAS Lecture and Datasets\SAS dataset\bodyfat.csv'
    OUT = BODYFAT
    DBMS = CSV
    REPLACE;
RUN;
PROC CONTENTS DATA = BODYFAT;
RUN;
Interpretation: Automatically imports raw data from a specified CSV file path into a new SAS dataset called BODYFAT. Overwrites any existing dataset with the same name (REPLACE). PROC CONTENTS is then run to verify the dataset's metadata, such as variable names and data types.

/*25. CORR Procedure - Calculating BMI*/

DATA BODYFAT;
    SET BODYFAT;
    BMI = (weight*703/height**2);
RUN;
Interpretation: Modifies the existing BODYFAT dataset by using a Data step. It calculates a new variable, BMI (Body Mass Index), using a standard mathematical formula applied to the existing weight and height columns.

/*26. CORR Procedure - Correlation for neck, siri, and BMI */

PROC CORR DATA = BODYFAT NOMISS;
    VAR neck siri BMI;
RUN;
Interpretation: Calculates the correlation matrix specifically to see how the newly created BMI variable correlates with existing variables neck and siri (body fat percentage).

/*27. CORR Procedure - SGPLOT with Regression Line (neck vs. siri)*/

PROC SGPLOT DATA=BODYFAT;
    REG X=NECK Y=SIRI / LINEATTRS=(COLOR=RED THICKNESS=2);
    inset ("r" = "= 0.49" "P-value" = "<0.0001") ;
RUN;
Title "Scatter plot and regression line";
title;
*Interpretation: Generates a scatter plot comparing neck circumference and body fat (siri). It overlays a thick red line of best fit (REG) and inserts a custom text box (inset) directly on the graph to display the statistical findings (correlation coefficient and p-value).

/*28. CORR Procedure - SGPLOT with Regression Line (BMI vs. siri before outlier removal)*/

PROC SGPLOT DATA=BODYFAT;
    REG X=BMI Y=SIRI / LINEATTRS=(COLOR=RED THICKNESS=2);
    inset ("r" = "= 0.37" "P-value" = "<0.0001") ;
RUN;
Title "Before removing the outlier";
title;
*Interpretation: Creates a scatter plot and regression line to visualize the relationship between BMI and body fat. This serves as a "before" snapshot to show how extreme data points might be skewing the trend line.

/*29. CORR Procedure - Outlier Removal and Correlation*/

DATA BODYFAT2;
    SET BODYFAT;
    IF BMI > 120 THEN DELETE;
RUN;
PROC CORR DATA = BODYFAT2 NOMISS;
    VAR neck siri BMI;
RUN;
*Interpretation: Cleans the data by creating a new dataset (BODYFAT2) that deletes any records containing an impossible or extreme BMI value (greater than 120). It then recalculates the correlations to see how removing the outlier changed the statistical relationships.

/*30. CORR Procedure - SGPLOT with Regression Line (BMI vs. siri after outlier removal)*/

PROC SGPLOT DATA=BODYFAT2;
    REG X=BMI Y=SIRI / LINEATTRS=(COLOR=RED THICKNESS=2);
    inset ("r" = "= 0.72" "P-value" = "<0.0001") ;
RUN;
Title "After removing the outlier";
title;
*Interpretation: Re-plots the BMI vs. body fat relationship using the cleaned dataset. The inset reveals that removing the outlier significantly improved the correlation (from r=0.37 to r=0.72).

/*31. REG Procedure - General Form*/

PROC REG DATA=input_data_set <options>;
    MODEL dependent=independent1 independent2 / <options>;
    <optional statements>;
RUN;
*Interpretation: Outlines the core syntax for performing ordinary least squares linear regression. The MODEL statement establishes the equation structure, predicting one dependent variable using one or more independent continuous variables.

/*32. GLM Procedure - General Form*/

PROC GLM DATA=input_data_set <options>;
    MODEL dep=independ1 independ2 / <options>;
    <optional statements>;
RUN;
*Interpretation: Outlines the syntax for the General Linear Model procedure. Unlike PROC REG, PROC GLM can easily handle categorical variables (using a CLASS statement) alongside continuous predictors.

*/33. Simple Linear Regression - Data Input (Rats)*/

DATA RATS;
    INPUT WEIGHT AGE;    
    DATALINES;
76 28
89 33
154 35
189 37
180 38
180 47
241 66
320 67
271 70
370 82
;
RUN;
*Interpretation: Creates a small dataset named RATS by manually typing in data rows directly within the SAS script using the DATALINES command.

/*34. Simple Linear Regression - PROC REG*/

PROC REG DATA = rats;
    MODEL age = weight / clb;
RUN;
*Interpretation: Fits a simple linear regression model to predict a rat's age based on its weight. The / clb option asks SAS to output the confidence limits for the estimated regression coefficients (intercept and slope).

/*35. Simple Linear Regression - PROC GLM*/

PROC GLM DATA = rats;
    MODEL age = weight / solution;
RUN;
*Interpretation: Performs the exact same regression as above but uses the GLM procedure instead. The / solution option is required here to force SAS to print the parameter estimates (coefficients), which PROC REG does by default.

*36. Multiple Linear Regression - Data Input (Phys)

DATA phys;
    INPUT score age height weight gender;    
    DATALINES;
41 6 45 40 2
41 7 48.5 66 2
...
70 8 51.5 67 1
;
RUN;
/*Interpretation: Manually constructs a dataset (phys) containing physical exam scores alongside several demographic and physical predictor variables, including a categorical gender variable coded as 1 or 2.

/*37. Multiple Linear Regression - PROC GLM*/
/*For PROC GLM*/
PROC GLM DATA = phys;
    CLASS gender (REF='2') ;
    MODEL score = age gender height weight / solution;
RUN;
Interpretation: Fits a multiple regression model to predict score. Because gender is categorical, the CLASS statement is used to inform SAS. (REF='2') tells SAS to use group '2' as the baseline reference category when calculating the effect of gender.

/*38. Multiple Linear Regression - Data Preparation for PROC REG*/

/*For PROC REG*/
DATA PHYS;
    SET PHYS;
    IF GENDER = 1 THEN sex = 1 ;
    ELSE sex = 0 ;
RUN;
Interpretation: Because PROC REG cannot process categorical variables via a CLASS statement, this step manually creates a "dummy variable" (sex) coded as 0 or 1. This converts the categorical data into a numerical format suitable for standard regression.

/*39. Multiple Linear Regression - PROC REG*/

PROC REG DATA = phys;
    MODEL score = age sex height weight / p clb;
RUN;
*Interpretation: Runs the multiple regression using PROC REG with the newly created numeric dummy variable (sex). The / p option asks for predicted values and residuals, and clb requests confidence bounds for the estimates.

/*40. Multiple Linear Regression - Stepwise Model Selection*/
/*Model selection*/
PROC REG DATA = phys;
    MODEL Score = age sex height weight / clb
    SELECTION = STEPWISE
    SLENTRY = 0.3
    SLSTAY = 0.3 ;
RUN;
*Interpretation: Automates the process of building the best predictive model. The STEPWISE selection method adds or removes variables one by one based on their statistical significance. The SLENTRY and SLSTAY set the p-value thresholds (0.30) a variable must meet to enter or remain in the model.

/*41. ANOVA Procedure - General Form*/

PROC ANOVA DATA=input_data_set <options>;
    CLASS independent1 independent2;
    MODEL dependent=independent1 independent2;
    <optional statements>;
RUN;
*Interpretation: Outlines the syntax for performing Analysis of Variance. PROC ANOVA is optimized for balanced data (equal group sizes). The categorical grouping variables must be declared in the CLASS statement before the MODEL statement.

/*42. ANOVA Procedure - Data Import (Words)*/
DATA WORDS;
    INFILE "C:\SAS LECTURE AND DATASETS SAS DATASET WORDS.CSV" DLM=',' FIRSTOBS=2;
    INPUT WORD METHOD $;
RUN;
Interpretation: Imports an external CSV file containing reading test scores (WORD) and the teaching method used (METHOD). FIRSTOBS=2 tells SAS to skip the header row.

/*43. ANOVA Procedure - Data Analysis with Welch's Test*/

PROC ANOVA DATA=WORDS;
    CLASS METHOD;
    MODEL WORD = METHOD;
    MEANS METHOD / HOVTEST WELCH;
RUN;
*Interpretation: Runs a one-way ANOVA to see if scores differ by method. It specifically tests the assumption that variances are equal across groups (HOVTEST). If that assumption fails, the WELCH option provides a secondary, robust ANOVA test that doesn't rely on equal variances.

/*44. ANOVA Procedure - Multiple Comparison Test (LSD)*/

PROC ANOVA DATA=WORDS;
    CLASS METHOD;
    MODEL WORD = METHOD;
    MEANS METHOD / LSD ALPHA=0.05;
RUN;
*/Interpretation: If the overall ANOVA is significant, this runs a post-hoc analysis using Fisher's Least Significant Difference (LSD) test. It compares every group against every other group at a 5% error rate (ALPHA=0.05) to pinpoint exactly which methods produce statistically different scores.

/*45. GENMOD Procedure - General Form*/

SAS
PROC GENMOD DATA=input_data_set;
    CLASS independent1;
    MODEL dependent = independent1 independent2 / dist=<option> link=<option>;
RUN;
*Interpretation: Outlines the syntax for Generalized Linear Models. This is used when the outcome variable is not normally distributed (e.g., binary outcomes, count data). The user must specify the target probability distribution (dist=) and the appropriate mathematical link function (link=)
/*If you were planning to run a two-independent samples t-test, you can use the Mann-Whitney U test via PROC NPAR1WAY instead.  If you were planning to run a paired t-test, you can use the Paired Samples Wilcoxon Test instead*/
/*Normality test-shapiro wilk*/
proc univariate data=your_dataset normal;
    var your_variable;
run;
/*If p-value > 0.05: You fail to reject the null hypothesis. This means your data is normally distributed.

If p-value < 0.05: You reject the null hypothesis. This means your data is not normally distributed.*/
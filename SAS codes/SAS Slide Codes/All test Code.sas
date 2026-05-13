**PRINT Procedure

PROC PRINT DATA=dataset;
RUN;

**Plot Procedure

PROC PLOT DATA=dataset;
PLOT vertical_variable*horizontal_variable;
RUN;

**MEANS Procedure

PROC MEANS DATA=dataset MEAN MEDIAN STD MIN MAX;
VAR var1 var2;
RUN;

**FREQ Procedure

PROC FREQ DATA=dataset;
TABLE var1*var2*var3;
RUN;

*Or*

PROC FREQ DATA=dataset;
TABLE var1 var2;
RUN;

**UNIVARIATE Procedure

PROC UNIVARIATE DATA=dataset;
VAR var1 var2;
RUN;

**PLOT Procedure

PROC PLOT DATA=dataset;
PLOT y*x;
RUN;




**SUMMARY Procedure

PROC SUMMARY DATA=dataset;
VAR var1 var2;
OUTPUT OUT=outdata MEAN=;
RUN;

**T-test One Sample

PROC TTEST DATA=dataset H0=mu;
VAR var1;
RUN;

**T-test Two Sample

PROC TTEST DATA=dataset;
CLASS group;
VAR var1;
RUN;

**Paired T-test

PROC TTEST DATA=dataset;
PAIRED var1*var2;
RUN;

**Mann-Whitney U Test

PROC NPAR1WAY DATA=dataset WILCOXON;
CLASS group;
VAR var1;
RUN;

**Wilcoxon Paired Test

PROC UNIVARIATE DATA=dataset;
VAR diff;
RUN;

**REG Procedure

PROC REG DATA=dataset;
MODEL y = x1 x2;
RUN;
QUIT;

**GLM Procedure

PROC GLM DATA=dataset;
CLASS group;
MODEL y = group;
RUN;

**ANOVA Procedure

PROC ANOVA DATA=dataset;
CLASS group;
MODEL y = group;
RUN;

**GENMOD Procedure

PROC GENMOD DATA=dataset;
MODEL y = x1 x2 / DIST=NORMAL;
RUN;

**CORR Procedure

PROC CORR DATA=dataset;
VAR var1 var2;
With var3;
RUN;

**SGSCATTER Procedure

PROC SGSCATTER DATA=dataset;
PLOT y*x;
RUN;
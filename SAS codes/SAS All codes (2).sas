/*--------------------------------------------------Slide 1-----------------------------------------------------------------------*/
%put %sysget(HOME); /* This prints your home folder path in the log. It tells you where your personal storage folder is in SAS. */

/* creates a library name (sta324) for that folder */
libname sta324 "/home/u64456796/";

/*Manual Data Entry*/
DATA WEIGHT_CLUB;
INPUT IDNUMBER NAME $ TEAM $ STARTWEIGHT ENDWEIGHT; 
LOSS = STARTWEIGHT - ENDWEIGHT;
DATALINES;
1023 DAVID_SHAW RED 189 165
1049 AMELIA_SERRANO YELLOW 145 124
1219 ALAN_NANCE RED 210 192
1246 RAVI_SINHA YELLOW 194 177
1078 ASHLEY_MCKNIGHT RED 127 118
; 
RUN;

PROC PRINT data=WEIGHT_CLUB;
RUN;

/*Importing an External Text File
If your exam requires you to read a .txt or .csv file,
 you must upload it to your Files (Home) folder first. Use the INFILE statement pointing to your cloud directory.
 Click “Server Files and Folders”
Open Home (or your folder like /home/u64456796/)
Click Upload button (⬆ icon)

Select:

demographic.txt*/

DATA demographic;
INFILE '/home/u64456796/demographic.txt';
INPUT Gender $ Age Height Weight;
RUN;

/* 4. Creating a New Dataset from an Existing One
Use the SET statement to copy an existing dataset (demographic) and
 modify it by adding a calculated BMI variable. */

DATA newdemo;
SET demographic;
BMI=(Weight/2.2)/(Height * 0.0254)**2;
RUN;

/*Creates a new dataset (newdemo) based on the demographic dataset and calculates
BMI using weight (converted from pounds to kg) and height (converted from inches to meters).*/

/*5. Running Analytical Procedures
Good SAS programmers use explicit dataset references (DATA=) and explicit step boundaries (RUN;). Run these to view the data you just created.*/
 
TITLE 'List of the Demographic Data';
PROC PRINT DATA=newdemo;
RUN;

/*It prints the entire dataset newdemo in the output window, with the title:
“List of the Demographic Data” */

/*Run Frequency Tables:*/
TITLE 'Gender Frequencies';
PROC FREQ DATA=newdemo;
TABLE Gender;
RUN;

/* Gives Frequency	Percent	Cumulative Frequency	Cumulative Percent */

/*It creates a frequency table for the variable Gender showing:

Count of each gender category
Percentage distribution
Possibly cumulative values (depending on output options) */

/*Run Summary Statistics:*/
TITLE "Summary Statistics";
PROC MEANS DATA=newdemo;
VAR Age Height Weight BMI;
RUN;
/* Gives N	Mean	Std Dev	Minimum	Maximum */

/*Example 6: Combined DATA and PROC Steps */
data newdemo;
set demographic;
BMI = (Weight/2.2)/((Height*.0254)**2);
run;
title "Gender Frequencies";
proc freq data=newdemo;
table Gender;
run;
/*Explanation: Demonstrates proper step boundaries with explicit RUN statements between DATA
and PROC steps.*/


/*Documentation Syntax Template 
DATA output-SAS-data-set <DROP=variables><KEEP=variables>;
SET SAS-data-set <options>;
BY variables;
RUN; */
DATA output_demo (KEEP=Gender Age);
    SET newdemo;
    BY Gender;
RUN;

Explanation: Shows standard SAS documentation syntax where italic text represents user-
supplied values, uppercase bold shows required keywords, angle brackets indicate optional syntax,
and vertical bars show mutually exclusive options.

/*--------------------------------------------------Slide 2-----------------------------------------------------------------------*/

/*To customize the view of the data table, select the arrow next to Columns to hide the columns area and then select the Maximize View icon */
/*Right-Click Menu: You can right-click any column heading to access options for filtering and sorting.  

Sorting Options: Available choices include Sort Ascending, Sort Descending, and Sort by Data Order.  

Filtering Task: The slide instructs how to use the Add Filter option to show only rows where the Invoice is greater than or equal to $30,000.  

Action: Select "Add Filter," choose the condition from the drop-down, enter the value in the text box, and click Filter.*/

/*As you select options and customize the table, SAS Studio generates SAS code that you can use. To view the query code, click the Display Query button on the toolbar */
PROC SQL;
    CREATE TABLE WORK.query AS
    SELECT Make, Model, 'Type'n, Origin, DriveTrain, MSRP, Invoice, 
           EngineSize, Cylinders, Horsepower, MPG_City, 
           MPG_Highway, Weight
    FROM sashelp.cars; /* You must specify the source table here */
QUIT;
QUIT;
PROC DATASETS NOLIST NODETAILS;
CONTENTS DATA=WORK.query OUT=WORK.details;
RUN;
PROC PRINT DATA=WORK.details;
RUN;

/*. PROC SQL:Creates a new dataset WORK.query by selecting specific variables from sashelp.cars.
PROC DATASETS (CONTENTS):Extracts metadata (structure info like variables, types, observations) of WORK.query into WORK.details
PROC PRINT:Displays the dataset WORK.details (the structure summary).*/

/*-----------------------------------Slide 3-----------------------------------------------*/
/* 1. Create the library 'mozart' pointing to YOUR cloud folder */
libname mozart "/home/u64456796/"; 

/* 2. Create the dataset 'test_scores' inside that library */
data mozart.test_scores;
    length ID $ 3 Name $ 15;
    input ID $ Score1-Score3 Name $;
datalines;
1 90 95 98 Cody
2 78 77 75 Preston
3 88 91 92 Russell
;
run;

/* 3. Print it to prove it exists */
proc print data=mozart.test_scores;
run;

/*Referencing the temporary Work library:
data Test_Scores;
/* is the same as *
data work.Test_Scores; */

/*Reading data with datalines and saving to a permanent library:*/
data mozart.test_scores;
    length ID $3 Name $15;
    input ID $ Score1-Score3 Name $;
    datalines;
1 90 95 98 Cody
2 78 77 75 Preston
3 88 91 92 Russell
;
run;
/*Creates a dataset with ID, Name, and three scores using inline data (datalines).*/

/*Copying a dataset from one permanent library to another:*/
libname OHPRSAS 'D:\Data\OHPR_SHARED\SAS_Training\SAS_101_Learning_SAS_by_Example\Data\SAS_Datasets';

data ohprsas.testdat;
    set mozart.test_scores;
run;
/*Defines a library (OHPRSAS) and saves a copy of mozart.test_scores as ohprsas.testdat*/

/*Reading a standard text file*/
data demographics;
    infile 'D:\Data\OHPR_SHARED\SAS_Training\SAS_101_Learning_SAS_by_Example\Data\Text_and_CSV\mydata.txt';
    input Gender $ Age Height Weight;
run;

/*Imports data from a text file into a dataset demographics with variables Gender, Age, Height, and Weight*/

/*Reading a CSV file using the DSD option:*/
data demographics;
    infile 'D:\Data\OHPR_SHARED\SAS_Training\SAS_101_Learning_SAS_by_Example\Data\Text_and_CSV\mydata.csv' dsd;
    input Gender $ Age Height Weight;
run;

/*Imports CSV data into demographics using DSD to correctly handle comma-separated values.
Uses comma ( , ) as default delimiter
Handles missing values correctly (e.g., ,,)
Treats quoted text as one value
(e.g., "New York" stays together, not split) */

/*Specifying a custom delimiter:*/
data demographics;
    infile 'D:\Data\mydata.txt' dlm=':';
    input Gender $ Age Height Weight;
run;
/*Reads a text file with colon (:) as delimiter and creates a dataset.DLM specifies the delimiter (separator) used in the input file.*/

/*Using a FILENAME statement for a single file:*/
filename snoopy 'c:\books\learning\mydata.txt';

data demographics;
    infile snoopy;
    input Gender $ Age Height Weight;
run;
/*FILENAME snoopy 'c:\books\learning\mydata.txt';
1. Creates a file reference (alias) named snoopy for the external text file
INFILE snoopy;
2. Tells SAS to read data from that referenced file
INPUT Gender $ Age Height Weight;
3. Reads variables from the file into the dataset */

/*Using a FILENAME statement to read multiple files at once:*/
filename filea (
    'D:\Data\OHPR_SHARED\Tasha_C\ASC\Rawdata\or_assoc_master_ASC_12Q1.txt',
    'D:\Data\OHPR_SHARED\Tasha_C\ASC\Rawdata\or_assoc_master_ASC_12Q2.txt',
    'D:\Data\OHPR_SHARED\Tasha_C\ASC\Rawdata\or_assoc_master_ASC_12Q3.txt'
);

data test;
    infile filea DSD;
    input PC_ID COLLECTION_PROCESS_CYCLE $ PATIENT_LEVEL_DATA_TYPE $
          COLLECTION_TYPE $ PATIENT_STATE $ PATIENT_STATE_AND_COUNTY $
          PROVIDER_FACILITY $;
run;

/* This code combines multiple text files into one dataset and reads structured fields from them.

🔹 Step-by-step meaning
FILENAME filea (...)
1.Groups 3 separate .txt files under one reference name (filea)
DATA test;
2. Creates a new dataset called test
INFILE filea DSD;
3. Reads all files together, handling:
delimited data (CSV-like structure)
missing values and quoted text correctly
INPUT ...;
4. Defines variables to be read from each record (mix of numeric and character fields) */

/*Subsetting data to create a new dataset: Using SET*/
data Females;
    set AllData;
    where gender = 'F';
run;
/*DATA Females;
1.Creates a new dataset called Females
SET AllData;
2.Reads data from the dataset AllData
WHERE gender = 'F';
3.Filters rows where gender is F (female only)*/

/*Applying conditional logic (If/Then) to a dataset:*/
libname mozart 'c:\books\learning';

data testdata;
    set mozart.test_scores;
    where score ge 90 and gender = 'F';
run;

data winners;
    set testdata;
    if score ge 98 then top_perc = 'Top 2 Percent';
    else if score ge 95 then top_perc = 'Top 5 Percent';
    else if score ge 90 then top_perc = 'Top 10 Percent';
run;

/*
1.libname-Assigns a library reference (mozart) to a folder on disk.
2.Creates testdata by filtering female students with score ≥ 90.
3.Creates winners and classifies scores into performance categories. */

/*Creating a temporary dataset for the PROC examples:*/
data demographics;
    infile datalines;
    input Gender $ Age Height Weight;
    datalines;
M 50 68 155
F 23 60 101
M 65 72 220
F 35 65 133
M 15 71 166
;
run;

/*
DATA demographics;
1.Creates a dataset called demographics
INFILE DATALINES;
2.Tells SAS data will be entered inside the program
INPUT Gender $ Age Height Weight;
3.Defines variables and reads values
DATALINES;
4.Starts manual data entry section

The rows:

M 50 68 155
F 23 60 101
... /*
/*PROC PRINT*/
/* Basic PROC Print */
proc print data=demographics; 
run;

/* PROC Print with options (noobs, obs, var) */
proc print noobs data=demographics (obs=2);
    var Gender Height;
run;

/*
First PROC PRINT:Displays the entire dataset demographics in table form.
Second PROC PRINT:
Displays:
1.Only first 2 observations
2.Only variables Gender and Height
3.Without observation numbers (noobs) */

/*PROC CONTENT*/
/* Basic PROC Contents */
proc contents data=demographics; 
run;

/* PROC Contents ordered by variable creation */
proc contents data=demographics varnum; 
run; 

/*
First PROC CONTENTS
Displays metadata of the dataset (variables, types, lengths, labels, etc.).

Second PROC CONTENTS
Same as above, but shows variables in the order they were created (input order) instead of alphabetical order.
*/

/*PROC FREQ*/
/* Basic PROC Freq */
proc freq data=demographics; 
run;

/* PROC Freq with specific tables and options (nocum, nopercent) */
proc freq data=demographics;
    table Gender / nocum nopercent;
run;

/* PROC Freq cross-tabulation */
proc freq data=demographics;
    table Gender*Weight;
run;

/* PROC Freq cross-tabulation in list format */
proc freq data=demographics;
    table Gender*Weight / list;
run;

/*
1. Basic PROC FREQ
Produces frequency tables for all variables in the dataset.
2.Shows frequency of Gender only, without:
cumulative frequency (nocum)
percentages (nopercent)
3. Cross-tabulation
Creates a two-way frequency table showing relationship between Gender and Weight.
4. Cross-tabulation (list format)
Same as above, but displays results in a simple list format instead of table grid.
PROC FREQ generates frequency tables; it can analyze single variables, create cross-tabulations, and display results with or without cumulative/percent or in list format.

/* PROC MEANS */
/* Basic PROC Means */
proc means data=demographics; 
run;

/* PROC Means with specific statistics, class, and var statements */
proc means data=demographics NMiss Mean Median;
    class Gender;
    var Height;
run;

/*Computes default descriptive statistics (like mean,SD, min, max, N) for all numeric variables.
Computes:

NMiss-number of missing values
Mean -average
Median -middle value
Grouped by:
CLASS Gender - separate statistics for each gender
Applied to:

VAR Height -only Height variable

/*Formats, Informats, and Data Import.Reading Fixed Column Data.
Example 9: Basic Input (No Informats)
Explanation: Reads data using column positions. Without informats, dates are read as character strings.*/

data financial;
    infile "D:\SHARED Training 101 - Learning SAS by Example and CSV.txt";
    input subj $ 1-3 dob $ 4-13 gender $ 14 Balance 15-21;
run;

/*
DATA financial;
1.Creates dataset financial
INFILE "....txt";
2.Reads data from an external text file
INPUT subj $ 1-3 dob $ 4-13 gender $ 14 Balance 15-21;
3.Reads variables using column positions (fixed-width format):
subj -columns 1–3 (character)
dob - columns 4–13 (character)
gender -column 14 (character)
Balance -columns 15–21 (numeric)

/*Example 10: Reading Data with Informats - Proper Date Handling

Explanation: Uses pointer controls (@) and informats to properly read data.
 The mmddyy10. informat converts the date string into a SAS numeric date value.*/

data financial;
    infile "D:\SHARED Training 101 - Learning SAS by Example and CSV.txt";
    input @1 subj $3. @4 dob mmddyy10. @14 gender $1. @15 balance 7.;
run;


/*
DATA financial;
1.Creates dataset financial
INFILE "...txt";
2.Reads external text file
INPUT @...
3.Uses pointer control (@position) to read specific columns:
@1 subj $3. → reads 3-character Subject ID starting at column 1
@4 dob mmddyy10. → reads date from column 4 in MMDDYY format
@14 gender $1. → reads 1-character gender at column 14
@15 balance 7. → reads numeric balance from column 15 (width 7) */

/*Using PROC IMPORT
Example 11 & 12: Basic PROC IMPORT Usage

Explanation: Imports a CSV file into SAS. OUT specifies the output dataset, DATAFILE is the source, DBMS indicates the file type,
 REPLACE overwrites existing datasets, and GETNAMES=yes uses the first row as variable names. */

PROC IMPORT OUT=work.Test
    DATAFILE="D:\SHARED\Cassoc\master\ASC12Q1.csv"
    DBMS=CSV REPLACE;
    GETNAMES=YES;
RUN;

/*
PROC IMPORT
1.Automatically reads external data into SAS
OUT=work.Test
2.Creates dataset Test in WORK library (temporary)
DATAFILE="...ASC12Q1.csv"
3.Path of the CSV file to import
DBMS=CSV
4.Specifies file type is CSV (comma-separated values)
REPLACE
5.Overwrites dataset if it already exists
GETNAMES=YES
6.Uses first row as variable names (column headers) */

/*Example 13 & 14: Customizing PROC IMPORT Generated Code

Explanation: You can copy the code PROC IMPORT generates from the log and modify it (e.g., changing lengths or types).*/

data WORK.TEST;
    %let EFIERR = 0; /* set the ERROR detection macro variable */
    infile "D:\SHARED Training 101 - Learning SAS by Example and CSV.csv"
           delimiter=',' MISSOVER DSD lrecl=32767 firstobs=2;
           
    informat ID $1.;
    informat Gender $1.;
    informat Age best32.;
    informat Salary best32.;
    /* ... additional informats ... */
    
    format ID $1.;
    format Gender $1.;
    format Age best12.;
    format Salary best12.;
    /* ... additional formats ... */
    
    input ID $ Gender $ Age Salary Ques1 Ques2 Ques3 Ques4 Ques5;
    
    if ERROR then call symputx('EFIERR',1);
run;
/*
DATA WORK.TEST;
1.Creates dataset TEST in WORK (temporary)
%let EFIERR = 0;
2.Initializes a macro variable to track input errors
INFILE ... delimiter=',' MISSOVER DSD firstobs=2;
3.Reads CSV file:
comma-separated values
DSD handles missing values and quoted text
MISSOVER prevents reading next line if missing values
firstobs=2 skips header row
INFORMAT statements
4.Define how raw data is read (input interpretation)
FORMAT statements
5.Define how data is displayed
INPUT ...
6.Reads variables from file into dataset
IF ERROR THEN CALL SYMPUTX(...)
7.sets error flag if reading problems occur



/*proc format Creating and Applying Formats (PROC FORMAT);
    /* Example 15: Character Format ($ prefix) */
    value $gender
        'M' = 'Male'
        'F' = 'Female';

    /* Example 16: Numeric Format (no prefix) */
    value YNscale
        1 = 'Yes'
        2 = 'No'
        3 = 'N/A';

    /* Example 17: Grouping Values */
    value $groupdata
        'ALWAYS', 'MOSTLY' = 'Like'
        'RARELY', 'NEVER'  = 'Dislike';

    /* Example 18: Ranges and Special Cases */
    value $grades
        'A' - 'C' = 'Passing'
        'D', 'F'  = 'Failing'
        'I'       = 'Incomplete Grade'
        ' '       = 'missing'
        other     = 'Data error';

    /* Example 19: Using LOW and HIGH keywords */
    value age
        low-17  = 'Minor'
        18-65   = 'Working adult'
        66-high = 'Retired';

    /* Example 20 & 21: Correcting Boundary Gaps with < */
    /* The < symbol means "up to but excluding" */
    value wages
        low-<300 = 'Less than average'
        300-<600 = 'Average'
        600-high = 'Above average';
run;
/*
Character format ($gender)
1.Converts 'M' → Male, 'F' → Female
Numeric format (YNscale)
2.Recodes numbers:
1 → Yes
2 → No
3 → N/A
Grouped values ($groupdata)
3.Combines categories:
ALWAYS / MOSTLY → Like
RARELY / NEVER → Dislike
Grades ($grades)
4.Classifies values:
A–C → Passing
D/F → Failing
I → Incomplete
blank → Missing
other → Data error
Age groups (age)
5.Creates ranges:
≤17 → Minor
18–65 → Working adult
≥66 → Retired
Wages (wages)
6.Uses boundary ranges:
<300 → Less than average
300–<600 → Average
≥600 → Above average */


/*Applying Formats
Example 22 & 26: Temporary Application (In PROC Step)

Explanation: Formats applied here only affect output. Multiple formats can be listed in one statement.*/

/*PROC PRINT DATA=test;
1.Displays dataset test
FORMAT ...;
2.Applies formats only for output (does not change data):
gender $gender. -uses custom format (e.g., M -Male, F - Female)
date mmddyy10. - displays date in MM/DD/YYYY format
dollar dollar12.2 - shows currency with 2 decimals
miles comma8. - adds commas for large numbers (e.g., 1,000)

comma8.
8 = total number of character spaces allowed
Includes digits + commas + minus sign
Example: 1,234,567 fits within 8 spaces
dollar12.2
12 = total width of the value
.2 = 2 digits after decimal point
Includes $, commas, digits, decimal point
Example: $12,345.60 */

/*Example 23: Permanent Application (In DATA Step)

Explanation: Formats become permanent attributes of the dataset.*/
data test;
    input Date Dollar Miles Gender $;
    format gender $gender.
           date mmddyy10.
           dollar dollar12.2
           miles comma8.;
    datalines;
17526 20096 21254 M
25964 52115 99628 M
74811 51484 54654 F
;
run;

/*Example 24: Overriding Permanent Formats

Explanation: A permanent format can be temporarily overridden in a PROC step.*/

proc print data=test;
    format date worddate.; /* Overrides mmddyy10. for this print only */
run;

/*PROC PRINT DATA=test;
1.Displays the dataset test
FORMAT date worddate.;
2.Overrides previous format (mmddyy10.) only for this output
3.Shows date in word form (e.g., 01JAN2026 → January 1, 2026) */

/*Example 25: Using Formats for Grouping in PROC FREQ

Explanation: The frequency table will show counts for the formatted categories ('Like' and 'Dislike') instead of the raw data.

SAS*/

proc freq data=testb;
    format Ques $groupdata.;
    table Ques;
run;

/*This code creates a frequency table for a variable after applying a custom format.*/


















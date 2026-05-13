data financial;
infile "/home/u64456407/SAS Folder-2/bank.txt";
input subi $ 1-3
dob $ 4-13
gender $ 14
balance 15-21;
run;

data financial;
infile "/home/u64456407/SAS Folder-2/bank.txt";
input @1 subi $3.
@4 dob mmddyy10.
@14 gender $1.
@15 balance 7.;
run;

proc import out= work.test;
datafile="C:\Users\ASUS\Downloads\SAS (Rumel SIr)\SAS Dataset\testcsv.csv";
DBMS= csv replace;
getnames=yes;
run;

proc format;
value $ gender
'M'='Male'
'F'='Female';
run;

proc format;
value $ YNscale
1='Yes'
2='No'
3='N/A';
run;

proc format;
value $groupdata
'ALWAYS', 'HOSTLY' = 'Like'
'RARELY', 'NEVER' = 'Dislike';
run;

proc format;
value $grades
'A' - 'C' = 'Passing'
'D', 'F' = 'Failing'
'I' = 'Incomplete'
'...' = 'Grade missing'
other = 'Data error';
run;

proc format;
value age
low-17 = 'Minor'
18-65 = 'Working adult'
66-high = 'Retired';
run;

proc format;
value wages
low-300 = 'Less than average'
301-600 = 'Average'
601-high = 'Above average';
run;

data test;
    input Date Dollar Miles Gender $;
    datalines;
    17526 20096 21254 M
    25964 52115 99628 M
    74811 51484 54654 F;
proc print data=test;
format gender $gender.;
run;

data test;
    input Date Dollar Miles Gender $;
    datalines;
    17526 20096 21254 M
    25964 52115 99628 M
    74811 51484 54654 F
;
proc print data=test;
format gender $gender. date mmddyy10.
    dollar dollar12.2 miles comma8.;
run;

data test;
    input Date Dollar Miles Gender $;
    datalines;
    17526 20096 21254 M
    25964 52115 99628 M
    74811 51484 54654 F
;
proc print data=test;
format gender $gender. date mdddyy10.
    dollar dollar12.2 miles comma8.;
run;

data test;
    input Date Dollar Miles Gender $;
    datalines;
    17526 20096 21254 M
    25964 52115 99628 M
    74811 51484 54654 F
;
proc print data=test;
format gender $gender. date mdddyy10.
    dollar dollar12.2 miles comma8.;
run;
title 'PROC Print #2';
proc print data=test;
run;

data test;
input Date Dollar Miles Gender $;
format gender $gender. date mmddyy10.
    dollar dollar12.2 miles comma8.;
datalines;
17526 20096 21254 M
25964 52115 99628 M
74811 51484 54654 F
;

data test;
input Date Dollar Miles Gender $;
format gender $gender. date mmddyy10.
    dollar dollar12.2 miles comma8.;
datalines;
17526 20096 21254 M
25964 52115 99628 M
74811 51484 54654 F
;
proc print data=test;
format date worddate.;
run;

data testb;
input Date Dollar Miles Gender $ Ques $;
datalines;
17526 20096 21254 M ALWAYS
25964 52115 99628 M MOSTLY
74811 51484 54654 F ALWAYS
32254 52268 69975 F NEVER
18542 55996 45217 F RARELY
;
proc format;
value $groupdata
'ALWAYS', 'MOSTLY' = 'Like'
'RARELY', 'NEVER' = 'Dislike';
run;
proc freq;
format ques $groupdata.;
table ques;
run;

data test;
input Date Dollar Miles Gender $;
label Date = 'Date of Hire'
    Dollar = 'Dollar Salary'
    Miles = 'Miles driven'
    Gender = 'Gender of Employee';
datalines;
17526 20096 21254 M
25964 52115 99628 M
74811 51484 54654 F
;
proc print data=test label;
format gender $gender. date mmddyy10.
    dollar dollar12.2 miles comma8.;
run;

data test;
input Date Dollar Miles Gender $ Lbs;
datalines;
17526 20096 21254 M 165
25964 52115 99628 M 220
74811 51484 54654 F 135
;
proc datasets library=work;
modify test;
format date mmddyy10. 
    dollar dollar12.2 
    miles comma8. 
    gender $gender.; 
rename lbs = Weight; 
label Date = 'Date of Hire' 
    Dollar = 'Dollar Salary' 
    Miles = 'Miles driven' 
    Gender = 'Gender of Employee' 
    Weight = 'Weight of Employee';
run;
libname mozart "/home/u64456407/SAS Folder-1";
data mozart.test_scores;
    length ID $ 3 Name $ 15;
    input ID $ Score1-Score3 Name $;
datalines;
1 90 95 98 Cody
2 78 77 75 Preston
3 88 91 92 Russell
;
run;

data demographics;
infile "/home/u64456407/SAS Folder-1/Mydata.txt";
input Gender $ 
    Age
    Height
    Weight;
run;

data demographics;
infile "/home/u64456407/SAS Folder-1/mydata.csv" dsd;
input Gender $
    Age
    Height
    Weight;
run;

filename snoopy "/home/u64456407/SAS Folder-1/Mydata.txt";
data demographics;
    infile snoopy;
    input Gender $ 
    Age 
    Height 
    Weight;
run;

filename filea "/home/u64456407/SAS Folder-1/Mydata.txt";
data test;
    infile filea DSD;
    input
        PC_ID
        COLLECTION_PROCESS_CYCLE $
        PATIENT_LEVEL_DATA_TYPE $ 
        COLLECTION_TYPE $ 
        PATIENT_STATE $
        PATIENT_STATE_AND_COUNTY $
        PROVIDER_FACILITY $;
run;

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

data Females;
set Alldata;
where gender='F';
run;

libname mozart "/home/u64456407/SAS Folder-1";
data testdata;
    set MOZART.TEST_SCORES;
    where score ge 90
        and gender='F';
run;
data winners;
    set testdata;
    if score ge 98 then top_perc = 'Top 2 Percent';
    else if score ge 95 then top_perc = 'Top 5 Percent';
    else if score ge 90 then top_perc = 'Top 10 Percent';
run;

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
proc print; run;

proc print noobs data=demographics (obs=2);
var Gender Height;
run;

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
proc contents; run;

proc contents varnum; run;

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
proc freq; run;

proc freq data=demographics;
table Gender / nocum nopercent;
run;

proc freq data=demographics;
table Gender*Weight;
run;

proc freq data=demographics;
table Gender*Weight / list;
run;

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
proc means; run;

proc means data=demographics NMiss Mean Median;
class Gender;
var Height;
run;


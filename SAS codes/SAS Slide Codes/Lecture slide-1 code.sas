** DATA step examples

data demographic;
infile "/home/u64456407/SAS Folder-1/Mydata.txt";
input Gender $ Age Height Weight;
run;

data newdemo; set demographic;
    BMI = (Weight / 2.2) / (Height*.0254)**2;
run;

** PROC step examples

title 'Gender Frequencies';
proc freq data=newdemo;
    table Gender;
run;

title 'Summary Statistics';
proc means data=newdemo;
    var Age Height Weight BMI;
run;

data newdemo; set demographic;
    BMI = (Weight / 2.2) / (Height*.0254)**2;
run;


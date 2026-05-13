/* ========================================================================= */
/* ULTIMATE SAS DATASET GENERATOR TEMPLATE                     */
/* ========================================================================= */

%let num_obs = 5000; /* Change to your required sample size */
%let seed = 12345;   /* Change to your Registration Number or provided seed */

data my_exam_dataset;
    /* 1. Set the random seed for reproducibility */
    call streaminit(&seed);

    /* Loop to generate 'N' observations */
    do ID = 1 to &num_obs;

        /* =============================================================== */
        /* 2. CONTINUOUS VARIABLES (Normal Distribution)                   */
        /* Syntax: rand('Normal', mean, standard_deviation)                */
        /* =============================================================== */
        Age = round(rand('Normal', 45, 12)); 
        
        /* Optional: Ensure age stays within realistic bounds */
        if Age < 18 then Age = 18;
        if Age > 90 then Age = 90;

        Height_cm = rand('Normal', 165, 10);
        Weight_kg = rand('Normal', 70, 15);
        Glucose_Level = round(rand('Normal', 110, 20), 0.1);

        /* =============================================================== */
        /* 3. CONTINUOUS VARIABLES (Uniform Distribution)                  */
        /* Syntax: rand('Uniform') * (max - min) + min                     */
        /* =============================================================== */
        Work_Hours = round(rand('Uniform') * (60 - 20) + 20); /* Between 20 and 60 */

        /* =============================================================== */
        /* 4. CONTINUOUS VARIABLES (Gamma Distribution - Right Skewed)     */
        /* Syntax: rand('Gamma', shape) * scale                            */
        /* =============================================================== */
        Health_Score = rand('Gamma', 2) * 1.5;

        /* =============================================================== */
        /* 5. CATEGORICAL VARIABLES (Binary - e.g., Male/Female, Yes/No)   */
        /* Use rand('Uniform') to generate percentages.                    */
        /* =============================================================== */
        /* Example: 45% Female, 55% Male */
        rand_sex = rand('Uniform');
        if rand_sex < 0.45 then Sex = 'Female';
        else Sex = 'Male';

        /* Example: 15% Diabetes Yes, 85% Diabetes No */
        rand_disease = rand('Uniform');
        if rand_disease < 0.15 then Diabetes = 'Yes';
        else Diabetes = 'No';

        /* =============================================================== */
        /* 6. CATEGORICAL VARIABLES (Multiple Levels)                      */
        /* Example probabilities: 35% Urban, 30% Suburbs, 35% Rural        */
        /* Note the cumulative limits: 0.35, then 0.35+0.30 = 0.65         */
        /* =============================================================== */
        rand_loc = rand('Uniform');
        if rand_loc < 0.35 then Location = 'Urban';
        else if rand_loc < 0.65 then Location = 'Suburbs';
        else Location = 'Rural';

        /* Example: 50% Employed, 30% Unemployed, 20% Other */
        rand_occ = rand('Uniform');
        if rand_occ < 0.50 then Occupation = 'Employed';
        else if rand_occ < 0.80 then Occupation = 'Unemployed';
        else Occupation = 'Other';

        /* =============================================================== */
        /* 7. DERIVED VARIABLES (Calculated from generated data)           */
        /* =============================================================== */
        BMI = Weight_kg / ((Height_cm/100)**2);

        /* Creating categories based on a continuous variable */
        if BMI < 18.5 then Weight_Status = 'Underweight';
        else if BMI < 25 then Weight_Status = 'Normal';
        else if BMI < 30 then Weight_Status = 'Overweight';
        else Weight_Status = 'Obese';

        /* =============================================================== */
        /* 8. CLEANUP AND OUTPUT                                           */
        /* =============================================================== */
        /* Drop the temporary probability variables so they don't show up  */
        drop rand_sex rand_disease rand_loc rand_occ;

        /* Write the current row to the dataset */
        output;
    end;
run;


/* ========================================================================= */
/* CHECKING THE GENERATED DATA (To ensure you did it right before the test)  */
/* ========================================================================= */

title "First 10 Observations of Generated Dataset";
proc print data=my_exam_dataset(obs=10);
run;
title;

title "Summary of Continuous Variables";
proc means data=my_exam_dataset n mean std min max;
    var Age Height_cm Weight_kg Glucose_Level Health_Score Work_Hours BMI;
run;
title;

title "Frequency of Categorical Variables";
proc freq data=my_exam_dataset;
    tables Sex Diabetes Location Occupation Weight_Status;
run;
title;

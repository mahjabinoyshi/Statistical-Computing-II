#1.Read the given dataset into R
exam_data2<-read.csv("C:\\Users\\oyshi\\Downloads\\Statistical Computing-II(STA356L)\\Dataset\\ObesityData.csv")

#2. Automatically find all categorical (character) variables
cat_var<-exam_data2[sapply(exam_data2,is.character)]
str(cat_var)
#Frequency for categorical Variable
table(exam_data2$Gender)
#Percentage for categorical variable
prop.table(table(exam_data2$Gender)*100)
#Cumulative Frequencies
cumsum(table(exam_data2$Gender))
#Repeat for every Categorical Variable.
#3.# ==========================================
# 1. Vertical Bar Diagram (e.g., Family History)
# ==========================================
tab_fam <- table(exam_data2$family_history_with_overweight)

barplot(tab_fam, 
        main = "Family History of Overweight", 
        xlab = "Has History?", 
        ylab = "Number of People", 
        col = c("lightblue", "salmon"),
        legend = rownames(tab_fam)) # Automatically adds the legend!

# ==========================================
# 2. Horizontal Bar Diagram (e.g., Transportation)
# ==========================================
# Good for variables with long category names!
tab_trans <- table(exam_data2$MTRANS)

barplot(tab_trans, 
        main = "Types of Transportation Used", 
        xlab = "Number of People", 
        ylab = "Transport Mode", 
        horiz = TRUE,               # This single command makes it horizontal
        col = rainbow(5))           # Automatically gives 5 different colors

# ==========================================
# 3. Pie Chart (e.g., Gender)
# ==========================================
tab_gender <- table(exam_data2$Gender)

pie(tab_gender, 
    main = "Gender Distribution", 
    col = c("pink", "lightblue"))

# Add the legend manually for pie charts
legend("topright", legend = rownames(tab_gender), fill = c("pink", "lightblue"))
#4.Calculate appropriate summary statistics (e.g., minimum, maximum, mean, median,mode, 1st quartile, 3rd quartile, standard deviation, variance, coefficient of variation,interquartile range, coefficient of quartile deviation, etc.) for each of the numerical variables.
num_vars<-exam_data2[sapply(exam_data2,is.numeric)]
#Base R's summary gives you: Min, Q1, Median, Mean, Q3, and Max
summary(num_vars)

#Create a quick shortcut function for the advanced stats
get_adv_stats <- function(x) {
  q1 <- quantile(x, 0.25)
  q3 <- quantile(x, 0.75)
  
  c(SD = sd(x), 
    Var = var(x), 
    IQR = IQR(x),
    CV_pct = (sd(x) / mean(x)) * 100, 
    CQD = (q3 - q1) / (q3 + q1))
}

#Apply your shortcut to all numeric columns at once!
sapply(num_vars, get_adv_stats)

#5.Present the numerical variables using suitable graphs (e.g., histogram, frequency curve,histogram with normal probability curve, box plot, stem and leaf plot, etc.).
hist(exam_data2$Age,prob=T)
lines(density(exam_data2$Age))
#Interpretation:The histogram shows that most ages are between 15 and 35, with a right-skewed distribution (a few older individuals).
#Box Plot (Best for finding outliers)
boxplot(exam_data2$Weight) #for numeric-categoric boxplot(DI~Age_cat,data=df)
# Stem and Leaf Plot (Best for small numbers, prints as text)
stem(exam_data2$Age)
#Interpretation:The distribution is highly right-skewed. The vast majority of the data is heavily concentrated between 18.0 and 26.0, with a long tail that stretches out to a maximum of 60.0

#6.Explain which summary measures and graphs are appropriate to present each individualvariable and why. [Hints: test normality for each of the numerical variables. If it follows normal distribution, present it using mean, standard deviation/variance, coefficient of variation, histogram, etc. and if it does not follow normal distribution, present it using median, interquartile range, coefficient of quartile deviation, box plot, etc.]
num_vars <- exam_data2[sapply(exam_data2, is.numeric)]
sapply(num_vars, function(x) shapiro.test(x)$p.value) #p < 0.05: Data is Non-Normal. Go with Non-Parametric (Wilcoxon / Kruskal-Wallis).
#If the p-value is < 0.05, the data is NOT normally distributed
#Since every single p-value is extremely close to zero (p < 0.05), we reject the null hypothesis for all variables. Therefore, NONE of the numerical variables in this dataset follow a normal distribution
#Because the Shapiro-Wilk test yielded p-values < 0.05 for all numerical variables, none of them follow a normal distribution. Non-normal data often contains skewness or outliers that distort the Mean and Standard Deviation. Therefore, robust measures like the Median and IQR, along with a Box Plot, are the most appropriate ways to accurately summarize and visualize the true center and spread of this data.

#7.Perform exploratory subgroup analysis: calculate summary statistics and draw graphs for each numerical variable by every categorical variable. For example, calculate minimum,maximum, mean, median, mode, 1st quartile, 3rd quartile, standard deviation, variance,coefficient of variation, interquartile range, coefficient of quartile deviation of age,height, weight, FCVC, CH2O, FAF, TUE separately for every level of the categorical,variables such as separately for male and female, smoker and non-smoker, ... so on.
# 1. Identify your numerical and categorical column names
nums <- c("Age", "Height", "Weight", "FCVC", "NCP", "CH2O", "FAF", "TUE")
cats <- c("Gender", "family_history_with_overweight", "FAVC", "CAEC", "SMOKE", "SCC", "CALC", "MTRANS")
# Write a custom function for the advanced stats
my_stats <- function(x) {
  c(mean=mean(x), sd=sd(x), var=var(x),cv = (sd(x) / mean(x)) * 100, IQR=IQR(x)) # ...etc
}

# 3. The loop stays exactly the same!
for (c in cats) {
  for (n in nums) {
    
    # Print stats
    print(tapply(exam_data2[[n]], exam_data2[[c]], my_stats))
    
    # Draw graph
    boxplot(exam_data2[[n]] ~ exam_data2[[c]], 
            xlab = c,           
            ylab = n,           
            main = paste("Boxplot of", n, "by", c), 
            col = "lightblue")  
  }
}
#-------------# 1. Just put one variable in each list:nums <- c("Age"),cats <- c("Gender")----------------------------

#8 Draw a scatter diagram between (i) age and weight, (ii) age and height and (iii) height and weight. Draw respective regression lines on the scatterplots. Also, draw a scatterplot matrix of all the numerical variables. Comment on your results.
#.i)Age vs Weight
plot(exam_data2$Age,exam_data2$Weight)
abline(lm(Weight ~ Age,data=exam_data2),col="red")
#ii)Age vs Height
plot(exam_data2$Age,exam_data2$Height)
abline(lm(Height ~ Age,data=exam_data2),col="green")
#iii)Height vs Weight
plot(exam_data2$Weight,exam_data2$height)
abline(lm(Weight~Height,data=exam_data2),col="pink") #Y ~ X(Dependent Variable ~ Independent Variable)
## 2. Scatterplot Matrix of ALL Numerical Variables

# ==========================================
# Automatically grabs all numerical columns and plots them against each other
pairs(exam_data2[sapply(exam_data2, is.numeric)], main = "Scatterplot Matrix")
cor(exam_data2[sapply(exam_data2, is.numeric)])#Correlation among varioous numerical variables

#9.Recode the variable MTRANS into MTRANS_RC in which both the ‘Walking’ and ‘Bike’ categories will be ‘Ownself’ and all other categories will be ‘Car’. Also, convertthe variable FCVC to a factor (name as FCVC_factor) by labeling 1 as ‘Never’, 2 as‘Sometimes’ and 3 as ‘Always’.
exam_data2$MTRANS_RC<-ifelse(exam_data2$MTRANS=="Walking","Ownself",ifelse(exam_data2$MTRANS=="Bike","Ownself","Car"))
# 2. Convert FCVC to a factor named FCVC_factor
exam_data2$FCVC_factor <- factor(exam_data2$FCVC, 
                                 levels = c(1, 2, 3), 
                                 labels = c("Never", "Sometimes", "Always"))
#10.Calculate body mass index (BMI) by using the formula, BMI = Weight/(Height)2.Make a categorical variable (name as BMI_cat) using the following categorization of BMI values: Less than 18.5 as ‘Underweight’; 18.5 to 24.9 as ‘Normal’; 25.0 to 29.9 as ‘Overweight’;Greater than 30 as ‘Obesity’.
exam_data2$BMI<-exam_data2$Weight/exam_data2$Height^2
exam_data2$BMI_cat<-ifelse(exam_data2$BMI<18.5,"Underweight",ifelse(exam_data2$BMI<=24.9,"Normal",ifelse(exam_data2$BMI<=29.9,"Overweight","Obesity")))

#11.Calculate BMI for respondents (i) whose age > 30 years, (ii) who are non-smokers, have physical activity of 2 days and drink more than 1 liter of water daily.
#.i.BMI whose age>30
age30<-subset(exam_data2,Age>30)
age30$BMI
#.ii. who are non-smokers, have physical activity of 2 days and drink more than 1 liter of water daily.
subset2<-subset(exam_data2,SMOKE=="no" & FAF==2 & CH2O>1)
subset2$BMI

#12.Create a new dataset (name as: obesity_sub) by taking the respondents whose height is more than 1.8 meter and who eat high caloric food frequently. Calculate mean and standard deviation of BMI using the obesity_sub dataset.
obesity_sub<-subset(exam_data2,Height>1.8 & FAVC=="yes")
mean(obesity_sub$BMI)
sd(obesity_sub$BMI)
#13.Calculate correlation between (i) age and weight, (ii) age and height and (iii) height and weight. Compare and contrast these results with the results of task number 8.
#(i) age and weight
cor(exam_data2$Age,exam_data2$Weight)
#(ii) age and height
cor(exam_data2$Age,exam_data2$Height)
#(iii) height and weight
cor(exam_data2$Height,exam_data2$Weight)
#Interpretation:Height & Weight: Strongest positive relationship ($r \approx 0.46$). Both the upward slope in Task 8 and the correlation value confirm that taller individuals generally weigh more.Age & Weight: Weak positive relationship ($r \approx 0.20$). The regression line is slightly upward, but the data is highly scattered.Age & Height: No linear relationship ($r \approx -0.02$). The correlation is near zero and the regression line is flat.
#14.Calculate correlation between age and BMI and comment on the relationship. Does thiscorrelation significantly differ from zero? Calculate correlation matrix of all the numerical variables. Comment on your results.
cor(exam_data2$Age,exam_data2$BMI)
# (ii) Test if correlation significantly differs from zero
cor.test(exam_data2$Age,exam_data2$BMI)
#Interpretation:Yes, the correlation significantly differs from zero.The Evidence: The p-value (< 2.2e-16) is extremely small (much less than 0.05). We reject the null hypothesis that the correlation is zero.
# (iii) Correlation Matrix of all numerical variables
# We use 'is.numeric' to automatically grab only the numbers
num_data <- exam_data2[, sapply(exam_data2, is.numeric)]
cor(num_data)
#Interpretation:Weight & BMI ($r = 0.935$): Very strong positive relationship; weight is the primary driver of BMI.Height & Weight ($r = 0.463$): Moderate positive relationship; taller individuals generally weigh more.Age & TUE ($r = -0.297$): Weak negative relationship; older respondents spend less time on technology.Age & BMI ($r = 0.244$): Weak positive relationship; BMI increases slightly with age, and the result is statistically significant ($p < 0.05$).Lifestyle Variables: Most correlations (e.g., FCVC, CH2O, NCP) are near zero, indicating no strong linear link to physical metrics.

#15. Using appropriate method, test whether the respondent’s (i) average age is equal to 30 years, (ii) average height is greater than to 1.7 meters, (iii) average consumption of water daily (CH2O) is equal to 2 liters and (iv) average BMI is less than 30. [Hints on appropriate method: among parametric and non-parametric tests, which is applicable in each individual question? If parametric, then z-test or t-test? Why?] 
#i
shapiro.test(exam_data2$Age) #Not normal
wilcox.test(exam_data2$Age, m=30,alternative="two.sided") 
#ii 
shapiro.test(exam_data2$Height) #Not normal
wilcox.test(exam_data2$Height, mu = 1.7, alternative = "greater") 
#iii 
shapiro.test(exam_data2$CH2O)
wilcox.test(exam_data2$CH2O, mu = 2) 
#iv 
wilcox.test(exam_data2$BMI, mu = 30, alternative = "less", exact = FALSE)  
#Since you are using wilcox.test, you are technically testing the Median, not the Mean.
# (i) Test if average age is equal to 30 years
# H0: mu = 30 vs Ha: mu != 30
t.test(exam_data2$Age, mu = 30)

# (ii) Test if average height is greater than 1.7 meters
# H0: mu = 1.7 vs Ha: mu > 1.7
t.test(exam_data2$Height, mu = 1.7, alternative = "greater")

# (iii) Test if average water consumption (CH2O) is equal to 2 liters
# H0: mu = 2 vs Ha: mu != 2
t.test(exam_data2$CH2O, mu = 2)

# (iv) Test if average BMI is less than 30
# H0: mu = 30 vs Ha: mu < 30
t.test(exam_data2$BMI, mu = 30, alternative = "less")
#.16. Using appropriate methods, test whether the average age, height and BMI of the respondents significantly differ between (i) male and female, and (ii) smoker and non-smoker. Also, test whether the BMI value is higher for the respondents with family history of overweight and lower for those who monitor their calorie consumption. [Hints on appropriate method: among parametric and non-parametric tests, which is applicable in each individual question? If parametric, then z-test or t-test? Why?]
#(i) Age:  
wilcox.test(Age ~ Gender, data = exam_data2) 
wilcox.test(Age ~ SMOKE, data = exam_data2)  
#(ii) Height: 
wilcox.test(Height ~ Gender, data = exam_data2) 
wilcox.test(Height ~ SMOKE, data = exam_data2) 
#(iii) BMI: 
wilcox.test(BMI ~ Gender, data = exam_data2) 
wilcox.test(BMI ~ SMOKE, data = exam_data2) 
#(iv) 
wilcox.test(BMI ~ SCC, data = exam_data2, alternative = "less")
#17. Using appropriate methods, test whether there are significant variations in the average age, height and BMI of the respondents among different groups of CAEC, CALC and MTRANS. Also, identify which pairs of the group means of each variable significantly differ (perform multiple comparison).  Kruskal-Wallis test and Dunn’s for Age, Height, and BMI by CAEC, CALC, and MTRANS 
            # Install and load the FSA package for Dunn's test 
library(FSA) 
kruskal.test(Age ~ CAEC, data = exam_data2)      
dunnTest(Age ~ CAEC, data = exam_data2, method = "bonferroni") 
kruskal.test(Height ~ CAEC, data = exam_data2) 
dunnTest(Height ~ CAEC, data = exam_data2, method = "bonferroni")     
kruskal.test(BMI ~ CAEC, data = exam_data2) 
dunnTest(BMI ~ CAEC, data = exam_data2, method = "bonferroni")        
kruskal.test(Age ~ CALC, data = exam_data2)  
dunnTest(Age ~ CALC, data = exam_data2, method = "bonferroni")        
kruskal.test(Height ~ CALC, data = exam_data2)  
dunnTest(Height ~ CALC, data = exam_data2, method = "bonferroni")      
kruskal.test(BMI ~ CALC, data = exam_data2)  
dunnTest(BMI ~ CALC, data = exam_data2, method = "bonferroni")              
kruskal.test(Age ~ MTRANS, data = exam_data2)   
dunnTest(Age ~ MTRANS, data = exam_data2, method = "bonferroni") 
kruskal.test(Height ~ MTRANS, data = exam_data2) 
dunnTest(Height ~ MTRANS, data = exam_data2, method = "bonferroni")     
kruskal.test(BMI ~ MTRANS, data = exam_data2) 
dunnTest(BMI ~ MTRANS, data = exam_data2, method = "bonferroni")   
#Interpretation:Use the P.adj column for identifying pairs. If $P.adj < 0.05$, the difference is statistically significant, meaning the groups are truly different and the result isn't just due to random chance.
#18. Using appropriate method, test whether there is significant association between BMI and (i) gender, (ii) family history with overweight, (iii) smoking, (iv) FAVC, (v) CAEC, (vi) SCC, (vii) CALC and (viii) MTRANS. Report the contingency tables, row/column/total percentages and table of expected cell count. [Hints on appropriate method: among asymptotic and exact tests, which is applicable in each individual question and why?]
# Example for (i) BMI_cat and Gender
# 1. Create the Contingency Table
tab_gender <- table(exam_data2$BMI_cat, exam_data2$Gender)
print(tab_gender)

# 2. Row, Column, and Total Percentages
prop.table(tab_gender, 1) # Row %
prop.table(tab_gender, 2) # Column %
prop.table(tab_gender)    # Total %

# 3. Perform the Test
chi_gender <- chisq.test(tab_gender)

# 4. Table of Expected Cell Counts
chi_gender$expected

# 5. Check if Fisher's Exact Test is needed
# If any value in chi_gender$expected < 5, run:
fisher.test(tab_gender, simulate.p.value = TRUE)
chi_gender
#Interpretation:Since your p-value ($1.295 \times 10^{-7}$) is significantly less than the standard alpha level of 0.05, you reject the null hypothesis of independence.

#19. Create a new dataset (give name as: obesity_small) from the obesity dataset keeping the variables only: Gender, Age, Height, Weight, family history with overweight, FAVC, CH20, SCC, FAF, TUE and CALC. Create another dataset (namely: obesity_new) by dropping the variables FAF, TUE and CALC from the obesity_small dataset. Using the obesity_new dataset, fit a multiple linear regression model of Weight on Gender, Age,Height, family history with overweight, FAVC, CH20 and SCC. Interpret the outputs of the model including estimates of the parameters. How much variation of Weight is explained by the explanatory variables of your model (Multiple coefficient of determination ? Predict the weight of a 23 years old male respondent having family history with overweight, Height = 1.77, FAVC = yes, CH20 = 1 and SCC = no.
# Create obesity_small with specific columns
obesity_small <- exam_data2[, c("Gender", "Age", "Height", "Weight", "family_history_with_overweight", "FAVC", "CH2O", "SCC", "FAF", "TUE", "CALC")]

# Create obesity_new by dropping the last three
obesity_new <- obesity_small[, 1:8]
# Fit Multiple Linear Regression
model <- lm(Weight ~ ., data = obesity_new)

# Show Results (Look for Coefficients and Multiple R-squared)
summary(model)
# # Define the person
# person <- data.frame(Gender="Male", Age=23, Height=1.77, 
#                      family_history_with_overweight="yes", 
#                      FAVC="yes", CH2O=1, SCC="no")
# 
# # Get the answer
# predict(model, person)

#20. (i) From the Obesity Dataset (ObesityData.csv), identify the significant factors affecting BMI. To do this, first, perform the model building/variable selection using a suitable method. Then, present the final fitted model including estimates of the parameters, their confidence intervals, p-values. Comment on your findings. Comment on the goodness of fit of the final model/How well the model fitted with the data (F statistics with its p-value, 𝐑𝟐, adjusted 𝐑𝟐, And AIC Value)? Find the predicted values and the residuals.  (ii) Perform model adequacy checking (check model assumptions) and examine whether each of the model assumptions is satisfied or not. Give justification of your answer. Propose alternative solutions if any model assumption is not satisfied.  (iii) Find if there is any outlier in the data. Also, discuss whether the outliers (if any) are influential or not.
# 1. Fit the full model with all available numeric and categorical variables
full_model <- lm(BMI ~ Gender + Age + Height + Weight + family_history_with_overweight + 
                   FAVC + FCVC + NCP + CAEC + SMOKE + CH2O + SCC + FAF + TUE + CALC + MTRANS, 
                 data = exam_data2)

# 2. Perform stepwise variable selection
final_model <- step(full_model, direction = "both", trace = 0)

# 3. Present final fitted model results
summary(final_model)
confint(final_model) # 95% Confidence Intervals

# 4. Get Goodness of Fit metrics
AIC(final_model)

# 5. Extract Predicted Values and Residuals
predicted_values <- predict(final_model)
residuals_values <- residuals(final_model)

#ii.(ii) Model Adequacy Checking
# Generate diagnostic plots
par(mfrow=c(2,2))
plot(final_model)
#Linearity: Satisfied. The residuals show no distinct non-linear pattern in the "Residuals vs Fitted" plot.

#Normality: Satisfied. Points in the "Normal Q-Q" plot closely follow the diagonal line, indicating normally distributed errors.

#Homoscedasticity: Partially Satisfied. There is slight fan-shaping in the "Scale-Location" plot.

#Solution: Use log-transformation of BMI if strict accuracy is needed.

#Independence: Satisfied. No visible correlation pattern exists in the residual sequence.

#(iii) Outliers & Influence
#Outliers: Observations 164, 505, and 503 are identified as outliers due to high standardized residuals.

#Influential Points: None. No points cross the Cook’s Distance threshold in the "Residuals vs Leverage" plot, meaning outliers are not distorting the model results.
#21. Draw a random sample of size n = 50 from the Obesity Dataset (ObesityData.csv) usingthe last three digits of your registration number as seed number. Repeat the tasks 10-14and the task 16 using this sample. Discuss if any different methods you had to apply toperform the assigned tasks on this sample. Also, compare the results of the analysis of sampled data and original data.
# Draw random sample of size n = 50
#i)
set.seed(003) 
sample_data <- exam_data2[sample(nrow(exam_data2), 50), ]
#ii)
sample_data$BMI <- sample_data$Weight / sample_data$Height^2
sample_data$BMI_cat <- ifelse(sample_data$BMI < 18.5, "Underweight",
                              ifelse(sample_data$BMI <= 24.9, "Normal",
                                     ifelse(sample_data$BMI <= 29.9, "Overweight", "Obesity")))
#iii)
# i. Age > 30
sample_age30 <- subset(sample_data, Age > 30)
# ii. Non-smokers, FAF=2, CH2O > 1
sample_behaviors <- subset(sample_data, SMOKE == "no" & FAF == 2 & CH2O > 1)
#iv)
obesity_sub_sample <- subset(sample_data, Height > 1.8 & FAVC == "yes")
mean(obesity_sub_sample$BMI)
sd(obesity_sub_sample$BMI)
#v)
# Correlations for Sample
cor(sample_data$Age, sample_data$Weight)
cor(sample_data$Age, sample_data$Height)
cor(sample_data$Height, sample_data$Weight)

# Correlation Test for Age vs BMI
cor.test(sample_data$Age, sample_data$BMI)
t.test(Age ~ Gender, data = sample_data)
t.test(BMI ~ SMOKE, data = sample_data)
table(sample_data$SMOKE)
#In the original data, the relationship between BMI and smoking was analyzed via t-test. However, in the random sample of $n=50$, only one respondent was a smoker. Because a group must have at least two observations to calculate variance, a t-test could not be performed. This highlights how small sample sizes can fail to capture rare categories, leading to a loss of statistical power compared to the original dataset

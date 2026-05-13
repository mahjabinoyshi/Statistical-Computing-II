#Generate Dataset For Exam:
set.seed(2021134003)
n <- 10000
Gender <- sample(c("Male", "Female"), n, replace = TRUE, prob = c(0.48, 0.52))

Diet_type <- sample(c("Vegetarian", "Non-Vegetarian", "Vegan", "Pescatarian"), n, replace = TRUE, prob = c(0.2, 0.6, 0.1, 0.1))

Sleep_quality <- sample(c("Poor", "Average", "Good"), n, replace = TRUE, prob = c(0.2, 0.5, 0.3))

Employment_status <- sample(c("Employed", "Unemployed", "Retired", "Student"), n, replace = TRUE, prob = c(0.6, 0.2, 0.1, 0.1))

Height <- ifelse(Gender == "Male", rnorm(n, mean = 175, sd = 8), rnorm(n, mean = 162, sd = 7))

Weight <- ifelse(Gender == "Male", rnorm(n, mean = 78, sd = 12), rnorm(n, mean = 65, sd = 10))

Waist_circumference <- ifelse(Weight > 80, rnorm(n, mean = 95, sd = 10), rnorm(n, mean = 80, sd = 8))

Physical_activity <- ifelse(Employment_status == "Employed", rnorm(n, mean = 120, sd = 40), rnorm(n, mean = 180, sd = 50))

Heart_rate <- ifelse(Physical_activity > 150, rnorm(n, mean = 70, sd = 8), rnorm(n, mean = 78, sd = 10))

Glucose_level <- ifelse(Diet_type == "Non-Vegetarian", rnorm(n, mean = 110, sd = 15), rnorm(n, mean = 95, sd = 12))

Work_hours <- ifelse(Employment_status == "Employed", rnorm(n, mean = 45, sd = 5), rnorm(n, mean = 10, sd = 5))

Stress_level <- ifelse(Work_hours > 40, rnorm(n, mean = 60, sd = 15), rnorm(n, mean = 40, sd = 15))

Vitamin_D_level <- ifelse(Sleep_quality == "Poor", rnorm(n, mean = 25, sd = 5), rnorm(n, mean = 35, sd = 5))


main_data <- data.frame(Gender, Diet_type, Sleep_quality, Employment_status,
                        Height, Weight, Waist_circumference, Heart_rate, Glucose_level,
                        Physical_activity, Work_hours, Stress_level, Vitamin_D_level)

exam_data <- main_data[sample(nrow(main_data), 2000, replace = FALSE), ]

View(exam_data)

#1.a.i:Display Structure of your generated dataset.Create a Frequency Table for Gender
str(exam_data)
table(exam_data$Gender)
# Interpretation:
# The dataset has 2000 observations and 13 variables (mix of categorical and numeric).
# Categorical variables include Gender, Diet type, Sleep quality, and Employment status.
# Remaining variables are numeric health-related measures (e.g., height, weight, glucose, stress).
# Gender distribution: 1045 females and 955 males → slightly more females.

#1.a.ii:Use a bar diagram to present the distribution of Diet_type.Also present the percentage of Sleep_Quality using a pie chart.
barplot(exam_data$Work_hours) #Barplot For numeric column
barplot(table(exam_data$Diet_type)) #Barplot For Categorical Column
prop.table(table(exam_data$Diet_type))*100 #Percentage
x <- prop.table(table(exam_data$Diet_type))*100 #Barplot with percentage
bp <- barplot(x)
text(bp, x, sprintf("%.1f%%", x))
#Interpretation:The majority are Non-Vegetarian (61.55%), while Vegetarian (20.15%) is the second largest group; Pescatarian (9.05%) and Vegan (9.25%) represent small and nearly equal proportions.

#Present the percentage of Sleep_Quality using a pie chart.
pie(table(exam_data$Sleep_quality))
x <- prop.table(table(exam_data$Sleep_quality)) * 100
pie(x, labels = sprintf("%s\n%.1f%%", names(x), x))
#Interpretation:The majority reported [Largest Category] ([X]%), followed by [Next Category] ([Y]%) and [Smallest Category] ([Z]%).

#1.b.a:Compute appropriate summary statistics for Physical activity and stress level.Justify your choice of summary statistics
summary(exam_data[c("Physical_activity", "Stress_level")])
summary(exam_data$Physical_activity)
summary(exam_data$Stress_level)
#Both are continuous numerical variables. The summary() function is the most appropriate because it instantly provides the central tendency (mean, median) and spread (minimum, maximum, and quartiles) needed to properly describe numerical distributions.
# (ii) Histogram with superimposed curve
hist(exam_data$Height,prob=T)
lines(density(exam_data$Height))

# (iii) Normal probability plot
qqnorm(exam_data$Vitamin_D_level)
qqline(exam_data$Vitamin_D_level)
#Interpretation:(peak left=Right-skewed)The histogram for [Variable Name] shows a [shape: e.g., bimodal / symmetric / right-skewed] distribution, which indicates that the data [reason: e.g., contains distinct groups / is mostly clustered around the average].The points on the Q-Q plot [behavior: e.g., closely follow / deviate from] the straight reference line, suggesting that the variable is [conclusion: e.g., approximately normal / not perfectly normal].
# (i) Create the factor and draw the boxplot
exam_data$Diabetes_Status <- ifelse(exam_data$Glucose_level < 100, "Normal",ifelse(exam_data$Glucose_level <= 125, "Prediabetes", "Diabetes"))

boxplot(Heart_rate ~ Diabetes_Status, data = exam_data)
#Interpretation:The median heart rate and overall spread are nearly identical across all three groups. While each group has a few high outliers at the top, diabetes status does not appear to affect heart rate in this dataset
# (ii) Compare Quartiles and Coefficient of Variation (CV)
# Quartiles (summary gives min, Q1, median, Q3, max)
tapply(exam_data$Stress_level, exam_data$Sleep_quality, summary) #For comparison tapply(Number_Column, Category_Column, Function)

# Coefficient of Variation (Formula: SD / Mean * 100)
tapply(exam_data$Stress_level, exam_data$Sleep_quality, function(x) sd(x) / mean(x) * 100)
#The Golden Rule of CV: Higher = More Inconsistent.
#iv)Calculate descriptive statistics of Stress Level for the respondents who are Vegetarian, having Good Sleep Quality, Weight < 70 Kg and Physical Activity >140 hours.
#Filter the dataset based on all conditions
filtered_data <- subset(exam_data, Diet_type == "Vegetarian" & 
                          Sleep_quality == "Good" & 
                          Weight < 70 & 
                          Physical_activity > 140)

# Get the descriptive statistics for Stress Level
summary(filtered_data$Stress_level)
#2.i.Using an appropriate method, test whether the average Work Hours are less than 40 or not.
t.test(exam_data$Work_hours,mu=40,alternative = "less")
#Since the p-value (< 2.2e-16) is much less than 0.05, we reject the null hypothesis.
#ii.Do the average Vitamin D Level significantly differ between Poor and Others?
# 1. Group into "Poor" and "Others"
exam_data$Sleep_group <- ifelse(exam_data$Sleep_quality == "Poor", "Poor", "Others")

# 2. Run the t-test
t.test(Vitamin_D_level ~ Sleep_group, data = exam_data)
#iii.Recode the variable Employment Status into a new variable naming as Binary_Employment having two categories "Employed" and "Other". Also, test whether the proportion of Employed people are equal among males and females.
# 1. Recode into "Employed" and "Other"
exam_data$Binary_Employment <- ifelse(exam_data$Employment_status == "Employed", "Employed", "Other")

# 2. Test the proportions between Gender and the new variable
prop.test(table(exam_data$Gender, exam_data$Binary_Employment))
#c.The Golden Rule:Use a t-test when you are comparing exactly 2 groups (like Male vs. Female).Use ANOVA when you are comparing 3 or more groups.In Question (c), you were asked to compare Waist Circumference across Diet Types.If you look at your R code from the beginning, Diet_type has 4 categories: "Vegetarian", "Non-Vegetarian", "Vegan", and "Pescatarian".Because you are comparing 4 groups at the same time, you must use ANOVA.
#.Does Waist Circumference significantly differ across different Diet Types? If so, find the pairs of Diet Type that significantly differ.
# 1. Overall Test (ANOVA)
anova_model <- aov(Waist_circumference ~ Diet_type, data = exam_data)
summary(anova_model)

# 2. Pairwise Test (Tukey HSD)
TukeyHSD(anova_model)
#.Generate a contingency table of Employment Status and Diet Type, and test whether there is a significant association between these two variables.
# 1. Contingency Table
table(exam_data$Employment_status, exam_data$Diet_type)

# 2. Chi-Square Test of Independence
chisq.test(exam_data$Employment_status, exam_data$Diet_type)
#3.a:Present correlation matrix of all the numerical variables and comment on your results.Do all these correlations significantly differ from zero?
#1. Automatically find all Numeric variables
cor(exam_data[sapply(exam_data,is.numeric)])
#Interpretation:The correlation matrix shows that most relationships among variables are very weak (close to zero), indicating little or no linear association; however, a few moderate relationships exist, such as a positive correlation between weight and waist circumference (0.48) and between work hours and stress level (0.49), and negative correlations between physical activity and work hours (−0.53) and physical activity and heart rate (−0.31).
#3.a.Create a Scatterplot to examine relationship between Weight and Glucose level and draw the respective line on the scatter plot
plot(exam_data$Weight,exam_data$Glucose_level)
abline(lm(Glucose_level ~ Weight, data = exam_data), col = "red")
#Interpretation:Almost no relationship—points are widely scattered and the regression line is nearly flat, indicating weight has little effect on glucose level.
#3.b.i:Fit regression model to identify the significant factors affecting Glucose Level.By performing model building/variable selection using a suitable method,present the best fitted model including estimates of the parameter,their CI and p values.
# Automatically find the best model using step()
best_model <- step(lm(Glucose_level ~ ., data = exam_data, trace=0))
# Use [, 1:13] to only use the original columns and avoid the error!
best_model <- step(lm(Glucose_level ~ ., data = exam_data[, 1:13]), trace = 0)

summary(best_model)
confint(best_model)

# View parameters, p-values, and R-squared
summary(best_model)

# View confidence intervals
confint(best_model)
#Interpretation:Stepwise regression selected the best model (lowest AIC = 7964.8) with predictors: Diet_type, Height, Stress_level, Diabetes_Status. Among these, Diet_type and Diabetes_Status are highly significant (p < 0.001) with negative effects on glucose, while Height and Stress_level are not statistically significant (p > 0.05). The model explains ~78.8% of variation (R² = 0.788), indicating a good fit, and confidence intervals confirm significance for the important predictors.
#3.b.ii:Draw a sample size of 10 from the main dataset and predict the glucose level using sampled data based on your fitted model
sample_10 <- main_data[sample(nrow(main_data), 10), ]
predict(best_model, sample_10)
#Interpretation:These are the estimated Glucose Levels for the 10 randomly sampled individuals. The top numbers are their original row IDs, and the bottom numbers are their predicted glucose values.
# 3(b)(iii): Model Adequacy Checking
# ==========================================
par(mfrow = c(2, 2))
plot(best_model)
#Linearity (Top Left): Met. The red line is perfectly flat with random scatter.

#Normality (Top Right): Met. The dots follow the straight diagonal line.

#Constant Variance (Bottom Left): Met. The red line is flat and there is no funnel shape.

#No Outliers (Bottom Right): Met. No points cross the dashed red "Cook's distance" lines
#----------------------------If not met----------------------------------------
#Linearity fails (Curved scatter): Add a squared variable (Polynomial regression).

#Normality fails (Dots leave the straight line): Data transformation (Log or Square-root).

#Constant Variance fails (Funnel shape): Data transformation (Log).

#Outliers exist (Dots cross the dashed red lines): Remove those specific outlier data points from the dataset.
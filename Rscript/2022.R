# Write Your Registration Number Here
set.seed(2021134003) 

Age <- round(rnorm(n = 5000, mean = 59, sd = 17), 0)
Sex <- sample(c('Male', 'Female'), 5000, replace = TRUE, prob = c(0.21, 0.79))
Location <- sample(c('Urban', 'Suburbs', 'Rural'), 5000, replace = TRUE, prob = c(0.35, 0.19, 0.46))
Occupation <- sample(c('Employed', 'Unemployed', 'Other'), 5000, replace = TRUE, prob = c(0.30, 0.41, 0.29))
DBIS <- rgamma(n = 5000, shape = 2, rate = 0.11)
GAS <- rnorm(n = 5000, mean = 21, sd = 5.3)
DI <- rgamma(n = 5000, shape = 1.9, rate = 0.6)
VAS <- rnorm(n = 5000, mean = 55, sd = 21)
ADS <- rexp(n = 5000, rate = 0.46)
CVD <- sample(c('Yes', 'No'), 5000, replace = TRUE, prob = c(0.32, 0.68))
Diabetes <- sample(c('Yes', 'No'), 5000, replace = TRUE, prob = c(0.19, 0.81))

# Do NOT use cbind here, just pass the variables directly
examdata <- data.frame(Age, Sex, Location, Occupation, DBIS, GAS, DI,VAS, ADS, CVD, Diabetes)

#Que 1(a): How many males and females are in your generated dataset? Calculate their percentages and cumulative frequency. Present the variable 'Location' using bar diagram and the variable 'Occupation' using Pi chart.
table(examdata$Sex) #Female   Male 3993   1007
prop.table(table(examdata$Sex))*100 #Female   Male 79.86  20.14 
cumsum(table(examdata$Sex)) #Female   Male 3993   5000
#Present the variable 'Location' using bar diagram and the variable 'Occupation' using Pi chart.
barplot(table(examdata$Location))
tab_location<-table(examdata$Location)
barplot(tab_location,
        main="Type of Location",
        xlab="Location",
        ylab="Number of People",
        col=rainbow(3),
        legend=rownames(tab_location))
#Pie
tab_occ<-table(examdata$Occupation)
pie(tab_occ,main="Employment Distribution",col = rainbow(3))
#To show percentage on bar and pie use prop.table
barplot(prop.table(table(examdata$Location))*100)
x <- prop.table(table(examdata$Occupation))*100
pie(x,
    labels=paste0(round(x,1), "%"),
    col=rainbow(3),
    main="Employment Distribution (%)")

#Que 1(b)(i): Make a categorical variable (name as Age_cat) using the following categorization of Age: Less than 18 as 'Child'; 18 to 39.9 as 'Youth'; 40.0 to 59.9 as 'Mid Age'; 60 or above as 'Elderly'. Present the variable DI by different categories of age (Age_cat) using a box plot.
examdata$Age_cat<-ifelse(examdata$Age<18,"Child",ifelse(examdata$Age<=39.9,"Youth",ifelse(examdata$Age<=59.9,"Mid Age","Elderly")))
# Present the variable DI by different categories of age (Age_cat) using a box plot.
boxplot(DI~Age_cat,data=examdata)
#Similar Medians & Spread: The median Deprivation Index (DI) and the interquartile ranges (the gray boxes) are nearly identical across all four age groups. This suggests that a person's age category does not significantly affect their typical DI score.

#Presence of Outliers: The 'Elderly', 'Mid Age', and 'Youth' groups have many high outliers (the dots above the whiskers), indicating right-skewed distributions. The 'Child' group has fewer extreme high values.
#Que 1(b)(ii): Calculate mean, variance and coefficient of variation of GAS by Sex.#Subgroup analysis
# Subgroup analysis
nums <- c("GAS")
cats <- c("Sex")

# Write a custom function for the requested stats
my_stats <- function(x) {
  c(
    mean = mean(x), 
    var = var(x), 
    cv = (sd(x) / mean(x)) * 100  # Added Coefficient of Variation
  ) 
}

# The loop stays exactly the same!
for (c in cats) {
  for (n in nums) {
    # Print stats
    print(tapply(examdata[[n]], examdata[[c]], my_stats))
  }
}

#Que 1(c): Create a new dataset (name as: examdata_sub) by taking the people whose age is more than 20 years and who has no diabetes. Using the created 'examdata_sub' dataset, present the variables Age and ADS using suitable descriptive statistics. Should you use same descriptive measures for presenting both the variables? Justify your choice by testing normality of the variables.
examdata_sub<-subset(examdata,Age>20 & Diabetes=="No")
summary(examdata_sub$Age)
summary(examdata_sub$ADS)
#Test normality
shapiro.test(examdata_sub$Age)
shapiro.test(examdata_sub$ADS)
#p<0.001 Both Age and ADS are non-normally distributed; therefore, median and IQR are more appropriate than mean and standard deviation for describing both variables.
#Median and IQR for Age
median(examdata_sub$Age)
IQR(examdata_sub$Age)
#Median IQR for ADS
median(examdata_sub$ADS)
IQR(examdata_sub$ADS)

#Que 2(a)(i): Using appropriate method, test whether the average ADS is greater than 2 or not.
#Because the ADS variable failed the normality test in 1(c), a non-parametric test like the Wilcoxon Signed-Rank Test is appropriate. (Optional addition: However, due to the large sample size of $n=5000$, a one-sample t-test is also robust and valid under the Central Limit Theorem).
#Null Hypothesis: The true median/average ADS = 2.
#Alternative Hypothesis ($H_1$): The true median/average ADS > 2.
wilcox.test(examdata$ADS,mu=2,alternative = "greater") #pvalue gives 1
t.test(examdata$ADS,mu=2,alternative="greater")
#Since ADS is not normally distributed, the Wilcoxon signed-rank test is appropriate. The result (p = 1) shows no evidence that the median ADS is greater thanQue 2(a)(ii): Using appropriate method, test whether the average VAS significantly differ between male and female.
#Que 2(a)(ii): Using appropriate method, test whether the average VAS significantly differ between male and female.
# Test normality of VAS
#you don't need to run the Shapiro-Wilk test here.Because you can literally see the code rnorm in the exam question, you have "insider knowledge" that the data comes from a normal distribution.
shapiro.test(examdata$VAS) #VAS is normally distributed
t.test(VAS~Sex,data=examdata)

#Que 2(b): Using appropriate method, test whether there are significant variations in the average GAS among the people living in different locations. Also, perform multiple comparison analysis to identify which pairs of the group means significantly differ.
shapiro.test(examdata$GAS) #p=0.723 -the data is normally distributed.
# ANOVA test
anova_model <- aov(GAS ~ Location, data = examdata)
summary(anova_model)

# Multiple comparison (Tukey's HSD)
TukeyHSD(anova_model) 
#This means there is no statistically significant difference in the average GAS scores between any of the locations.

#Que 2(c): Test whether there is significant association between Occupation and CVD.
chisq.test(table(examdata$Occupation,examdata$CVD))
#There is no significant association between Occupation and CVD.

#Correlation matrix of multiple variables
#Que 3(a): Find the correlation matrix of Age, GAS and VAS. Comment on your results. Draw a scatter diagram between Age and DBIS. Interpret the graph.
cor(examdata[,c("Age","GAS","VAS")])
plot(examdata$Age,examdata$DBIS)
#Most observations cluster at low DBIS (≈0–40) across all ages.
#No clear relationship between Age and DBIS (no strong trend).
#A few outliers with high DBIS at various ages.
#Data is skewed and dense at the bottom (possible heteroscedasticity).

#Que 3(b): Identify the significant factors affecting VAS. By performing model building (variable selection) using suitable method, present the final fitted model including estimates of the parameters, their confidence intervals and p-values. Comment on your findings and the goodness of fit of the final model
## 1. Fit the full model with all available numeric and categorical variables
full_model <- lm(VAS ~ Age + Sex + Location + Occupation + 
                   DBIS + GAS + DI + ADS + CVD + Diabetes, 
                 data = examdata)
# 2. Perform stepwise variable selection
final_model <- step(full_model, direction = "both", trace = 0)
# 3. Present final fitted model results
summary(final_model) #Summary for estimates, p-values, and Goodness of Fit (R-squared)
confint(final_model) # 95% Confidence Intervals
# 4. Get Goodness of Fit metrics
AIC(final_model)

#A stepwise regression (both directions) was performed based on the Akaike Information Criterion (AIC). The stepwise procedure dropped almost all variables and presented the following final fitted model:
#VAS = \beta_0 + \beta_1(Diabetes)
#VAS = 54.84 + 1.33(DiabetesYes)
#p-value ($0.0855$) is greater than the 0.05 level of significance, and its 95% confidence interval includes zero. Therefore, at the 5% significance level, there are no significant factors affecting VAS in this dataset. (This is expected, as VAS was generated randomly and independently of all other variables).
#Multiple R-squared is 0.00059, meaning the model explains only about 0.059% of the variance in VAS.
par(mfrow=c(2,2))
plot(final_model)



#Que 3(c): Perform model adequacy checking to examine whether each of the model assumptions is satisfied or not. Give justification of your answer. Propose alternative solution if any model assumption is not satisfied.
par(mfrow=c(2,2))
plot(final_model)
#Residuals vs Fitted: No clear pattern, but huge spread → poor fit .roughly OK (no clear pattern, but trivial model)


#Q-Q plot: Strong deviation → non-normal residuals


#Scale-Location: Unequal spread → heteroscedasticity


#Residuals vs Leverage: Few mild points, no major influential cases.mostly OK (no strong Cook’s distance)


#Conclusion: Model assumptions violated; model is unreliable.

data1<-read.csv("C://Users//oyshi//Downloads//Statistical Computing-II(STA356L)//Exam dataset Today//Examdata_STA256L_2025.csv")
set.seed(2021134003)
sample_data<-data1[sample(nrow(data1),1000),]
str(sample_data)
write.csv(sample_data, file = "sample_data.csv", row.names = F)
str(sample_data)
#Ques no:1:a:i:Calculate Frequencies,percentages and Cumulative Percentages for the variables Work and Education.Present the variable Education using a Bar Diagram and the variable Work using a pie chart.Ensure your plots have proper titles and lables.
#Frequency for work and education
table(sample_data$Work)
# 32 people are looking for work,330 are not working and 638 are working.
table(sample_data$Education)
#Percentage for work and education
prop.table(table(sample_data$Work))*100
prop.table(table(sample_data$Education))*100
#Cumulative percentage
cumsum(prop.table(table(sample_data$Work))) * 100
cumsum(prop.table(table(sample_data$Education))) * 100
#Present the variable Education using a bar diagram
tab_edu <- table(sample_data$Education)
barplot(tab_edu, 
        main = "Education Level of Individuals", 
        xlab = "Level of Education",
        ylab="Number of Individuals",
        col = rainbow(5),
        cex.names = 0.5) 
#Pie Chart for work
tab_work <- table(sample_data$Work)

pie(tab_work, 
    main = "Work Distribution", 
    col = rainbow(length(tab_work)))
legend("topright", legend = rownames(tab_work), fill = rainbow(length(tab_work)))


#1:a:ii:
hist(sample_data$BMI,prob=T)
lines(density(sample_data$BMI))
#Normality of BMI
qqnorm(sample_data$BMI)
qqline(sample_data$BMI)
#.The points on the Q-Q plot deviate from] the straight reference line, suggesting that the variable BMI is not perfectly normal]


#1:b:i:
#BP Status
sample_data$BP_Status<-ifelse(sample_data$BPSys<120,"Normal",ifelse(sample_data$BPSys<=129,"Elevated","High"))

# Boxplot of weight and BPstatus
boxplot(Weight~BP_Status,data=sample_data)
#Mean Median Mode SD CV of BPSys and Totchol
summary(sample_data$BPSys)
summary(sample_data$TotChol)
x<-sd(sample_data$TotChol)
sd(sample_data$BPSys)
cv1 <-(sd(x) / mean(x)) * 100
cv1

# Create a subset 
examdata_sub<-subset(sample_data,Work=="Working" & Diabetes=="No")
shapiro.test(examdata_sub$Height)
shapiro.test(examdata_sub$Pulse)
summary(examdata_sub$Height)
median(examdata_sub$Pulse)
IQR(examdata_sub$Pulse)

#Filter the dataset based on all conditions
filtered_data <- subset(sample_data,Age>30 & Diabetes=="No")
str(filtered_data)
fivenum(filtered_data$Pulse)
summary(filtered_data$Pulse)

#2.a.i
library(ggplot2)

ggplot(sample_data, aes(x = Height, y = Weight, color = Gender)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) # Adds the linear regression line
#2.a.ii
shapiro.test(sample_data$Weight)
#
wilcox.test(sample_data$Weight,mu=80,alternative = "greater")
#2.b.i

## 1. Fit the full model with all available numeric and categorical variables
full_model <- lm(TotChol ~ Age + Gender + Race +Education  + 
                   MaritalStatus + Work + Height + Weight + BMI + Pulse + BPSys +BPDia +HealthGen +Depressed +SleepTrouble +PhysActive + BP_Status + Diabetes, 
                 data = sample_data)
# 2. Perform stepwise variable selection
final_model <- step(full_model, direction = "both", trace = 0)
# 3. Present final fitted model results
summary(final_model) #Summary for estimates, p-values, and Goodness of Fit (R-squared)
confint(final_model) # 95% Confidence Intervals
# 4. Get Goodness of Fit metrics
AIC(final_model)

#2.b.iii
set.seed(2021134003) 
random_sample <- sample_data[sample(nrow(sample_data), 15), ]
predict(final_model, random_sample)
#2.c
par(mfrow = c(2, 2))
plot(final_model)
# Linearity (Top Left):
# Approximately met. Points are mostly randomly scattered,
# though the red line shows slight curvature.

# Normality (Top Right):
# Not fully met. Points deviate from the straight line,
# especially in the upper tail hence residuals are not perfectly normal.

# Constant Variance (Bottom Left):
# Approximately met. Spread is fairly constant,
# though there is slight increase in variability.

# No Influential Outliers (Bottom Right):
# Mostly met. No major points strongly exceed Cook's distance,
# though a few observations have moderate leverage.

#If assumptions are not met 

# Linearity fails (Curved pattern):
# Add polynomial terms or transform variables.

# Normality fails (Q-Q plot far from line):
# Use log/square-root transformation or robust methods.

# Constant Variance fails (Funnel shape):
# Use log transformation or weighted regression.

# Influential Outliers exist:
# Investigate high leverage/Cook's distance points before removing


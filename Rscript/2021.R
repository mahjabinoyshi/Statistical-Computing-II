#1.Question 1: Write down the codes required to create the above dataset in R.
set.seed(003)
# Generate data for each type using rnorm(n, mean, sd)
suv <- data.frame(Type="SUV", Price=rnorm(25,35,13.5), HP=rnorm(25,235,55), City=rnorm(25,15,3), Hwy=rnorm(25,20,3.5))
sedan <- data.frame(Type="Sedan", Price=rnorm(50,30,15.5), HP=rnorm(50,200,65), City=rnorm(50,20,4.5), Hwy=rnorm(50,30,4))
sports <- data.frame(Type="Sports", Price=rnorm(25,55,30), HP=rnorm(25,285,90), City=rnorm(25,18,3), Hwy=rnorm(25,25,3))

# Combine them into one dataset called QCARS
QCARS <- rbind(suv, sedan, sports)
str(QCARS)
#Question 2a: Compute the frequencies and cumulative frequencies for Vehicle Type.
table(QCARS$Type)
cumsum(table((QCARS$Type)))

#Question 2b: Draw vertical and horizontal bar chart of Vehicle Type.
#Vertical Bar diagram
tab_vehicle<-table(QCARS$Type)
barplot(tab_vehicle,
        main="Type of Vehicles",
        xlab="Vehicles",
        ylab="Frequencies",
        col = rainbow(3),# Automatically gives 3 different colors
        legend = rownames(tab_vehicle)) # Automatically adds the legend!
#Horizontal Bar diagram
barplot(tab_vehicle,
        main="Horzontal Bar Diagram of Type of Vehicles",
        xlab="Vehicle Type",
        ylab="Frequency",
        col=rainbow(3),
        horiz = T,
        legend=row.names(tab_vehicle))
#Question 2c: Draw a histogram of MPG in City for all records and different vehicle types separately. Overlay normal curve... Also include mean and standard deviation...

# histogram of MPG in City for all records
x <- QCARS$City
hist(x, prob=TRUE)
lines(density(x))  # optional (not required)
curve(dnorm(x, mean(x), sd(x)), add=TRUE, col="red")  # THIS is normal curve

#--------------------------Grouped Histogram------------------------------------
#Syntax
library(ggplot2)
ggplot(QCARS, aes(x=values_var, fill=group_var)) +
  geom_histogram(color='black', alpha=0.4, position='identity') +
  scale_fill_manual(values=c('red', 'blue', 'purple'))
library(ggplot2)
#MPG(values_bar) over Different Vehicle Types(group_var)
ggplot(QCARS, aes(x=City, fill=Type)) +
  geom_histogram(color='black', alpha=0.4, position='identity') +
  scale_fill_manual(values=c('red', 'blue', 'purple'))
#Final Code (Correct one)
library(ggplot2)

ggplot(QCARS, aes(City)) +
  geom_histogram(aes(y=..density..), bins=10, fill="skyblue") +
  stat_function(fun=dnorm, args=list(mean=mean(QCARS$City), sd=sd(QCARS$City)), col="red") +
  facet_wrap(~Type)
mean(QCARS$City); sd(QCARS$City)

#Question 2d: Test for normality of the MPG in City and Highway data respectively.
shapiro.test(QCARS$City) #p=0.07.(p > 0.05 implies normal distribution)
shapiro.test(QCARS$Hwy)

#Question 2e: Present mean and standard deviation of Horsepower, MPG in City and Highway by Vehicle Type... in tabular format.
library(dplyr)

QCARS %>%
  group_by(Type) %>%
  summarise(
    HP_mean=mean(HP), HP_sd=sd(HP),
    City_mean=mean(City), City_sd=sd(City),
    Hwy_mean=mean(Hwy), Hwy_sd=sd(Hwy)
  )
#Question 2f: Test for the equality of MPG in City and Highway for SUV and Sedan vehicles.
# Create a subset with only SUV and Sedan
sub_data<-subset(QCARS,Type %in% c("SUV","Sedan"))
## Independent t-tests
t.test(City ~ Type, data=sub_data) #Sedan has significantly higher City and Highway MPG than SUV (p < 0.001)
t.test(Hwy ~ Type, data=sub_data) 

#Question 2g: Perform ANOVA to compare Horsepower and Highway performance for different types of vehicles. Also perform multiple classification analysis (Tukey's test).
# Horsepower
hp_anova <- aov(HP ~ Type, data=QCARS)#Vehicle type significantly affects HP (p < 0.001)
summary(hp_anova)
TukeyHSD(hp_anova) # Multiple classification analysis 
#Sports > Sedan (significant) #based on diff
#SUV ≈ Sedan (not significant)
#Sports > SUV (significant)

# Highway
hwy_anova <- aov(Hwy ~ Type, data=QCARS) #Vehicle type significantly affects Highway (p < 0.001)
summary(hwy_anova)
TukeyHSD(hwy_anova)
#Sports - Sedan = -6.418837 
#so Sedan > Sports (significant)
#Sedan > SUV (significant)
#Sports > SUV (significant)

#Question 2h: Draw scatter diagrams with appropriate labels for City and Highway performance against Horsepower. Overlay the regression lines with 95% confidence intervals...
library(ggplot2)

# City vs Horsepower
ggplot(QCARS, aes(x=HP, y=City)) + 
  geom_point() + 
  geom_smooth(method="lm", level=0.95) + 
  labs(title="City MPG vs Horsepower", subtitle="With 95% Confidence Interval", x="Horsepower", y="City MPG")

# Highway vs Horsepower
ggplot(QCARS, aes(x=HP, y=Hwy)) + 
  geom_point() + 
  geom_smooth(method="lm", level=0.95) + 
  labs(title="Highway MPG vs Horsepower", subtitle="With 95% Confidence Interval", x="Horsepower", y="Highway MPG")
#As horsepower increases, highway fuel efficiency moderately decreases, whereas city fuel efficiency shows only a very weak, highly variable decline.

#Question 2i: Determine the correlation coefficient... Also output these correlation coefficients in matrix format along with tests of significance.
cor(QCARS$HP,QCARS$City)
cor(QCARS$HP,QCARS$Hwy)
# Matrix format for HP, City, Hwy
cor(QCARS[, c("HP", "City", "Hwy")])
# Tests of significance individually
cor.test(QCARS$HP, QCARS$City)
cor.test(QCARS$HP, QCARS$Hwy) #Horsepower has no significant relation with City MPG, but shows a weak significant negative relationship with Highway MPG.
#Question 2j: Find the lines of regression of Retail Price on Horsepower, MPG in City, and MPG in Highway. What are the percentages of variability...
# Fit the multiple linear regression model
model <- lm(Price ~ HP + City + Hwy, data=QCARS)
summary(model)
#Equation: Price = 40.12 + 0.039(HP) + 0.147(City) - 0.655(Hwy)

#Variability Explained: 4.73%

#Overall Significant? No (p = 0.197 > 0.05)

#Variables Significant? None (all p-values > 0.05)
#########################################################################
#                 STA356: Statistical Computing-II                      #
#                R-codes for Lecture Slides 3 & 4                       #
#########################################################################

#########################################################################
# LECTURE 3: Data Summaries, Subsetting, Apply Functions
#########################################################################

### Practice: Cross-tabulation and Creating Variables
# Make a 2x2 table of sex and dog
# table(dat$sex, dat$dog)

# Create a 'BMI' variable using height and weight
# dat$bmi <- dat$weight * 703 / dat$height^2
# head(dat$bmi)

# Create an 'overweight' variable
# dat$overweight <- ifelse(dat$bmi > 30, 1, 0)
# head(dat$overweight)

# Exporting Data
# write.table(dat, "dat.txt", quote = F, row.names = F, sep = "	")
# write.csv(dat, "lec2_practice.csv", row.names = F)

### .rda Data Format
# Option-1: save() and load()
# save(dat, file="directory/dat.rda")
# name1 <- load("dat.rda")

# Option-2: saveRDS() and readRDS()
# saveRDS(dat, file="directory/dat.rda")
# name2 <- readRDS("directory/dat.rda")

### Removing Missing Values
# miss_dog_dat <- dat[!complete.cases(dat), ]
# dog_dat <- dat[complete.cases(dat), ]
# dog_dat2 <- na.omit(dat)

# Check dimensions
# dim(dog_dat)

# Unique values
# length(unique(dog_dat$id))
# length(dog_dat$id)

# Variable names
# names(dog_dat)

### Subsetting Data
# lab <- dog_dat[dog_dat$dog_type == "lab", ]
# head(lab)

# lab2 <- dog_dat[dog_dat$dog_type == "lab", 1:3]
# lab3 <- dog_dat[dog_dat$dog_type == "lab", c(2, 4, 6)]
# lab4 <- dog_dat[dog_dat$dog_type == "lab", c('id', 'dog_type', 'sex')]

# Select specific columns
# lab5 <- dog_dat[, c('height', 'weight')]
# lab5 <- dog_dat[, c(4, 5)]
# lab5 <- dog_dat[(names(dog_dat) %in% c('height', 'weight'))]

# Select specific rows
# lab6 <- dog_dat[c(3, 8, 11), ]
# lab6a <- dog_dat[1:10, ]

# Drop columns
# lab7 <- dog_dat[!(names(dog_dat) %in% c('height', 'weight'))]
# lab7 <- dog_dat[, c(-4, -5)]

# Filter by conditions
# lab8 <- dog_dat[dog_dat$age > 40, ]
# lab9 <- dog_dat[dog_dat$age > 60 | dog_dat$age < 40, ]
# lab10 <- dog_dat[dog_dat$sex == "M" & dog_dat$age >= 50, ]
# lab11 <- dog_dat[dog_dat$sex == "F" & dog_dat$age <= 70, c('id', 'dog_type')]


### Built-in/Base R Statistical Functions
x = c(1, 2, 4, 7, 9, 11)
mean(x)
median(x)
var(x)
sd(x)

x = c(1, 2, 4, 6, NA)
mean(x)
mean(x, na.rm=T)
median(x, na.rm=T)

# Quantiles
# quantile(dog_dat$weight)
# quantile(dog_dat$weight, seq(0, 1, 0.5))
# quantile(dog_dat$weight, 0.6)
# quantile(dog_dat$weight, c(0.4, 0.6))

### Apply Functions
data("mtcars")
head(mtcars)
apply(mtcars, 2, mean)

# lapply and sapply
l = list(a = 1:10, b = 11:20)
sapply(l, mean)

# tapply
str(mtcars$cyl)
levels(as.factor(mtcars$cyl))
tapply(mtcars$mpg, mtcars$cyl, mean)


#########################################################################
# LECTURE 4: Statistical Analysis (Tests and Regression)
#########################################################################

### Z-test and T-test: One sample
# Z-test Example
# x <- rnorm(50, mean = 7, sd = 2)
# library(BSDA) # Requires BSDA package for z.test
# z.test(x, alternative = "two.sided", mu = 9, sigma.x = 5)
# z.test(x, alternative = "less", mu = 10, sigma.x = 6)

# T-test Example
sal <- c(0.593, 0.142, 0.329, 0.691, 0.231, 0.793, 0.519, 0.392, 0.418)
t.test(sal, alternative = "greater", mu = 0.3)

# Real data Example
library(ggplot2)
data(midwest)
head(midwest$percollege, 10)
summary(midwest$percollege)

t.test(midwest$percollege, mu = 32, alternative = "less")
t.test(log(midwest$percollege), mu = log(32), alternative = "less")

# Wilcoxon signed-rank Test: One sample
wilcox.test(midwest$percollege, mu = 32, alternative = "less")


### T-test: Two independent samples
a <- c(175, 168, 168, 190, 156, 181, 182, 175, 174, 179)
b <- c(185, 169, 173, 173, 188, 186, 175, 174, 179, 180)
var.test(a, b) # Assumption for equal variances
t.test(a, b)

# Two independent samples with real data
library(dplyr)
df <- midwest %>%
  filter(state == "OH" | state == "MI") %>%
  select(state, percollege)

summary(df %>% filter(state == "OH") %>% .$percollege)
summary(df %>% filter(state == "MI") %>% .$percollege)

t.test(percollege ~ state, data = df)
t.test(log(percollege) ~ state, data = df)

# Mann-Whitney U test (Non-parametric)
wilcox.test(percollege ~ state, data = df)


### Paired T-test
data(sleep)
t.test(extra ~ group, data = sleep, paired = TRUE)

# Paired Samples: Wilcoxon Test
before <- c(200.1, 190.9, 192.7, 213, 241.4, 196.9, 172.2, 185.5, 205.2, 193.7)
after <- c(392.9, 393.2, 345.1, 393, 434, 427.9, 422, 383.9, 392.3, 352.2)
my_data <- data.frame(group = rep(c("before", "after"), each = 10), weight = c(before, after))

library(dplyr)
group_by(my_data, group) %>%
  summarise(
    count = n(),
    median = median(weight, na.rm = TRUE),
    IQR = IQR(weight, na.rm = TRUE)
  )

res <- wilcox.test(before, after, paired = TRUE)
res <- wilcox.test(weight ~ group, data = my_data, paired = TRUE)
res$p.value


### Proportion Tests
prop.test(x = 15, n = 32) # Compare with p = 0.5
prop.test(x = 15, n = 32, p = 0.7)

# Comparison of Two Population Proportions
library(MASS)
table(quine$Eth, quine$Sex)
prop.test(table(quine$Eth, quine$Sex), correct = FALSE)


### Chi-squared tests
# Using Kaggle Car Auction Data
# cars1 <- read.csv("https://biostat.jhsph.edu/~ajaffe/files/kaggleCarAuction.csv", as.is = TRUE)
# tab <- table(cars1$IsBadBuy, cars1$IsOnlineSale)
# cq <- chisq.test(tab)
# cq$p.value
# prop.test(tab)

# Manual Table Example
smoke <- matrix(c(51, 22, 43, 92, 21, 28, 68, 9, 22), ncol = 3, byrow = TRUE)
colnames(smoke) <- c("High", "Middle", "Low")
rownames(smoke) <- c("Current", "Former", "Never")
smoke <- as.table(smoke)

barplot(smoke, legend = T, beside = T, main = 'Smoking Status by SES')
margin.table(smoke)
margin.table(smoke, 1)
margin.table(smoke, 2)

prop.table(smoke)
prop.table(smoke, 1)
prop.table(smoke, 2)

chisq.test(smoke)

# Expected values
expected <- as.array(margin.table(smoke, 1)) %*% t(as.array(margin.table(smoke, 2))) / margin.table(smoke)
expected


### Fisher's Exact test
# fisher.test(tab)

TeaTasting <- matrix(c(3, 1, 1, 3), nrow = 2,
                     dimnames = list(Guess = c("Milk", "Tea"), Truth = c("Milk", "Tea")))
fisher.test(TeaTasting, alternative = "greater")


### Correlation
x <- c(5, 7, 9, 2, 4, 3, 9)
y <- c(3, 8, 7, 7, 5, 4, 6)
cor(x, y)

# library(mfp)
# data("bodyfat")
# bodyfat$BMI <- (bodyfat$weight * 703 / bodyfat$height**2)
# plot(bodyfat$neck, bodyfat$siri)
# reg1 <- lm(siri ~ neck, data = bodyfat)
# abline(reg1, col = "green")
# cor(bodyfat$neck, bodyfat$siri, method = "pearson")
# ct <- cor.test(bodyfat$neck, bodyfat$siri, method = "pearson")


### Linear Regression Analysis
# states.data <- readRDS("dataSets/states.rds")
# sts.ex.sat <- subset(states.data, select = c("expense", "csat"))
# summary(sts.ex.sat)
# cor(sts.ex.sat)
# plot(sts.ex.sat)

# Fit regression model
# sat.mod <- lm(csat ~ expense, data = states.data)
# summary(sat.mod)
# confint(sat.mod)

# Checking Assumptions
# par(mfrow=c(2,2))
# plot(sat.mod)
# lmtest::bptest(sat.mod)
# car::ncvTest(sat.mod)

# Multiple Regression & Comparing models
# sat.voting.mod <- lm(csat ~ expense + house + senate, data = na.omit(states.data))
# anova(sat.mod, sat.voting.mod)

# Categorical Predictors
# states.data$region <- factor(states.data$region)
# sat.region <- lm(csat ~ region, data = states.data)
# coef(summary(sat.region))

# Added-Variable plots
# library(car)
# avPlots(sat.voting.mod)


### Logistic Regression
# NH11 <- readRDS("dataSets/NatHealth2011.rds")
# NH11$hypev <- factor(NH11$hypev, levels = c("2 No", "1 Yes"))

# hyp.out <- glm(hypev ~ age_p + sex + sleep + bmi, data = NH11, family = "binomial")
# coef(summary(hyp.out))

# Transform coefficients to odds
# hyp.out.tab <- coef(summary(hyp.out))
# hyp.out.tab[, "Estimate"] <- exp(coef(hyp.out))

# Generating predicted values
# predDat <- with(NH11, expand.grid(age_p = c(33, 63), sex = "2 Female", bmi = mean(bmi, na.rm = TRUE), sleep = mean(sleep, na.rm = TRUE)))
# cbind(predDat, predict(hyp.out, type = "response", se.fit = TRUE, interval = "confidence", newdata = predDat))

# library(effects)
# plot(allEffects(hyp.out))

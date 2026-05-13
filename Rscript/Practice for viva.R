
df<-read.csv("C://Users//oyshi//Downloads//Statistical Computing-II(STA356L)//Exam dataset Today//Examdata_STA256L_2025.csv")
str(df)
set.seed(2021134003)
sample_data<-df[sample(nrow(df),1000),]
str(sample_data)
#freq
table(sample_data$Work)
prop.table(table(sample_data$Work)) *100
cumsum(prop.table(table(sample_data$Work))) * 100
#Bar diagram for education
tab_edu<-table(sample_data$Education)
pie(tab_edu,
    main="Distribution of Education",
    col=rainbow(length(tab_edu)))
legend("topright",legend=rownames(tab_edu),fill=rainbow(length(tab_edu)))

#
str(sample_data$BMI)
hist(sample_data$BMI,prob=T) #Right skew
lines(density(sample_data$BMI))

#
qqnorm(sample_data$BMI) #Concave up-Right skew
qqline(sample_data$BMI)

#
sample_data$BP_Status<-ifelse(sample_data$BPSys<120,"Normal",ifelse(sample_data$BPSys==120 |sample_data$BPSys<=129,"Elevated","Greater" ))
str(sample_data$BP_Status)
boxplot(Weight ~ BP_Status,data=sample_data)

#
summary(sample_data$BPSys)
mean(sample_data$BPSys)
median(sample_data$BPSys)
mode(sample_data$BPSys)
install.packages("DescTools")
library(DescTools)
Mode(sample_data$BPSys)
Mode(sample_data$TotChol)
summary(sample_data$TotChol)
summary(sample_data$BPSys)

#
examdata_sub<-subset(sample_data,sample_data$Work=="Working" & sample_data$Diabetes=="No")
shapiro.test(examdata_sub$Pulse)
median(examdata_sub$Pulse)
IQR(examdata_sub$Pulse)
mean(examdata_sub$Height)
var(examdata_sub$Height)
sd(examdata_sub$Height)
cv<- (sd(examdata_sub$Height)/mean(examdata_sub$Height)) *100
cv

#
subset2<-subset(sample_data, sample_data$Age>30 & sample_data$Diabetes=="No")
fivenum(subset2$Pulse)
summary(subset2$Pulse)
library(ggplot2)
ggplot(data = sample_data, aes(x = Height, y = Weight,color=Gender)) +
  geom_point() + geom_smooth(method=lm,se=F)



#
library(ggplot2)
ggplot(data = sample_data, mapping = aes(x = Weight, y = Height,color=Gender)) + geom_point() + geom_smooth(method=lm)

#
shapiro.test(sample_data$Weight)
wilcox.test(sample_data$Weight,mu=80,alterantive="greater")
#
full_model<-lm(TotChol ~ Age + Gender + Race +Education  +MaritalStatus + Work + Height + Weight + BMI + Pulse + BPSys +BPDia  +HealthGen +Depressed +SleepTrouble +PhysActive + BP_Status + Diabetes,data=sample_data )
final_model<-step(full_model,direction="both",trace=0)
summary(final_model)
confint(final_model)
AIC(final_model)


#
set.seed(2021134003)
random_sample<-sample_data[sample(nrow(sample_data),15),]
random_sample
predict(final_model,random_sample)
VIF(final_model)
DurbinWatsonTest(final_model)
install.packages("lmtest")
library(lmtest)
bptest(final_model)


#
par(mfrow=c(2,2))
plot(final_model)
plot(Weight ~ Height ,by= Gender,data=sample_data)



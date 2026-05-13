#########################################################################
#                 STA356: Statistical Computing-II                      #
#                R-codes for Lecture Slides 1 & 2                       #
#########################################################################

#########################################################################
# LECTURE 1: R Basics
#########################################################################

## Get working directory
getwd()

## Set/Change working directory
setwd("C:/STA356_SataComputing-II/R Progrmming")

## See the objects in working directory
list.files()

## See the objects in other directory
list.files("C:/STA356_SataComputing-II")

## Install a new package
# install.packages("Hmisc")

## Know more about a package
??Hmisc

## See the Installed Packages
library()

## Load an installed package in search path
library(Hmisc)
require(Hmisc)

## See which packages are currently loaded
search()

## See the currently available packages dataset
data()
data(package="datasets")

## See the 'mgcv' packages dataset
data(package="mgcv")

## To list the data sets in all *available* packages
data(package = .packages(all.available = TRUE))

## Load an available packages dataset
data(iris)

## Load an available packages dataset from other packages
data(columb, package="mgcv")

## Create a dataset by typing manually in data window
datatest <- edit(data.frame())

## See the class of an object
class(datatest)
class(datatest$age)
class(datatest$Gender)

## List the structure of the variables of a dataset
str(datatest)
str(iris)

## See the heading of a dataset
head(datatest)
head(iris)

## See the names of the variables of a dataset
names(datatest)
names(iris)

## See the dimension of an object
dim(datatest)
dim(iris)

## See an object in a data window
View(datatest)

## See the data of a particular variable in a dataset
datatest$age

## Attach a data frame in search path to access variables of a data frame directly
attach(datatest)
age

## Detach a data frame from search path
detach(datatest)
age
datatest$age

## Edit a dataset and save as a new dataset
newdatatest <- edit(datatest)

## Edit a dataset and replace the old dataset
fix(datatest)

## Save all the commands as a text file
# savehistory("C:/STA356_SataComputing-II/R Progrmming/lecture1.txt")


#########################################################################
# R Data Types and Structures
#########################################################################

### Types of Variables in R ###

# Character classes
Colors = c("Red", "Green", "Blue")
class(Colors)

# Factor classes
Colors.f = factor(c("Red", "Green", "Blue"))
class(Colors.f)

# Numeric classes
Numeric_Data = c(1, 2, 3, 4, 5)
class(Numeric_Data)

# Integer classes
Numeric_Data.int = c(1L, 2L, 3L, 4L, 5L)
class(Numeric_Data.int)

# Read table with text input as factor variables
combinedatatype = read.table(header = TRUE, stringsAsFactors = TRUE, text="
Tribe Length.m SizeRank
IceWings 6.4 1
MudWings 6.1 2
SeaWings 5.8 3
SkyWings 5.5 4
NightWings 5.2 5
RainWings 4.9 6
SandWings 4.6 7
")
str(combinedatatype)

# Convert variable SizeRank into an ordered factor variable
combinedatatype$SizeRank.f = factor(combinedatatype$SizeRank,
                                    ordered = TRUE,
                                    levels = c("1", "2", "3", "4", "5", "6", "7"))
str(combinedatatype)


### Data Structures in R ###

## Vectors ##
x <- c(2, 5, 3, 1)
y <- c(10, 2, 4, 7)
z <- c(1, 4, 2, NA)
intgr_var <- c(10L, 2L, 5L)
numbr_var <- c(0.4, 3.7, 2)
charctr_var <- c("Low", "Med", "High")
factr_var <- factor(c("MA", "MA", "CT", "ME"),
                    levels = c("CT", "ME", "MA", "NH", "RI", "VT"))

# For logical vectors, you can use T/TRUE and F/FALSE
log_var <- c(TRUE, FALSE, F, T)

# Individual elements
m <- 365
typeof(m)
length(m)

# Create an empty vector
emp_var <- vector("integer", 5)
emp_var

# Vector coercion
coe_var <- c(5L, 3.5, "A")
typeof(coe_var)

coe_var2 <- c(TRUE, FALSE, 46)
typeof(coe_var2)

# Combine multiple vectors
x_y <- c(x, y)
x_y

# Indexing vectors
x_y[1] # Access 1st element
x_y[3] # Access 3rd element
x_y[c(1, 4)] # Access 1st and 4th elements
x_y[13] # Returns NA if out of bounds

# Remove elements (negative indexing)
x_y[-8] 
x_y <- x_y[-8] 

# Replace elements
emp_var[2] <- 10
emp_var[emp_var < 1] <- 2
emp_var


## Matrices ##

# Creating matrices
mat_var <- matrix(1:6)
mat_var <- matrix(1:6, nrow = 3, ncol = 2)
mat_var2 <- matrix(1:6, nrow = 3, ncol = 2, byrow = TRUE)

typeof(mat_var)
length(mat_var)
attributes(mat_var)
class(mat_var)

# Row bind and Column bind
mat_var2 <- cbind(mat_var2, c(7, 8, 9))
mat_var2 <- rbind(mat_var2, c(20, 20, 20))
mat_var2

# Matrix indexing
mat_var[2, 1] 
mat_var[1, 2] 
mat_var[c(1, 2), 1] 
mat_var[, 1] 
mat_var[-1, ]

# Row and Column names
rownames(mat_var) <- c("Row1", "Row2", "Row3")
colnames(mat_var) <- c("Column1", "Column2")
mat_var

mat_var["Row3", "Column2"]
mat_var[3, 2] <- 10


## Arrays ##

# Creating an array
array1 <- array(c(1:27), dim=c(3, 3, 3), 
                dimnames = list(c("r1", "r2", "r3"), 
                                c("c1", "c2", "c3"), 
                                c("m1", "m2", "m3")))
array1

array2 <- array(c(1:18), dim=c(2, 3, 3))
rnames <- c("r1", "r2")
cnames <- c("c1", "c2", "c3")
mnames <- c("m1", "m2", "m3")
dimnames(array2) <- list(rnames, cnames, mnames)
array2

# Array indexing
array1[,,1] 
array1[2, 1, 3] 
array1[c(1, 2), c(2, 3), c(1, 2)] 
array1[1:2, 1:2, 2] 
array1[-1, -3, -2] 
array1[c(T, F, T), c(F, T, T), c(T, T, F)] 
array1[c("r1", "r3"), c("c2", "c3"), c("m1", "m2")] 

# Changing values
array1[1,,1] <- c(4, 4, 4) 

# Changing dimensions
arr1 <- array(1:18)
dim(arr1) <- c(3, 3, 2)
arr1

# Array Arithmetic
test_arr1 <- array(c(1:8), c(2, 2, 2))
test_arr2 <- array(c(9:16), c(2, 2, 2))

arr_add <- test_arr1 + test_arr2
arr_sub <- test_arr2 - test_arr1
arr_mul <- test_arr1 * test_arr2
arr_div <- test_arr2 / test_arr1
arr_pow <- test_arr1^2


## Factors ##
factr1 <- factor(x = c("Male", "Female", "Female", "Male", "Female", "Male"))
typeof(factr1)
str(factr1)
factr1[6] <- "Other" # Fails without "Other" in levels

factr2 <- factor(x = c("Female", "Male", "Male", "Female", "Male", "Female"))
factr3 <- factor(x = c("Dog", "Cat", "Apple", "Elephent", "Ball"))

# Defining levels
factr1 <- factor(x = c("Male", "Female", "Female", "Male", "Female", "Male"), 
                 levels = c("Male", "Female"))
factr1 <- factor(x = c("Male", "Female", "Female", "Male", "Female", "Male"), 
                 levels = c("Male", "Female", "Other"))
factr1[6] <- "Other" 

factr3 <- factor(x = c("Dog", "Cat", "Apple", "Elephent", "Ball"), 
                 levels = c("Dog", "Cat", "Apple", "Elephent", "Ball"))

# Ordinal Variables as Factor
Temprtr1 <- factor(x = c("High", "Low", "Low", "High", "Medium"), 
                   ordered = TRUE, levels = c("Low", "Medium", "High"))

# Renaming Factor labels
factr1 <- factor(x = c("Male", "Female", "Female", "Male", "Female", "Male"), 
                 levels = c("Male", "Female"), labels = c("M", "F"))

factr11 <- factor(x = c(1, 2, 2, 1, 2, 1), labels = c("Male", "Female"))

# Binary factor contrasts
test <- c("male", "female")
as.factor(test)
contrasts(as.factor(test))
binary1 <- contrasts(factor(test, levels=c("male", "female")))
binary2 <- contrasts(factor(test, levels=c("female", "male")))


## Data Frames ##
df_var <- data.frame(x, z, factr_var)
ncol(df_var)
nrow(df_var)

colnames(df_var) <- c("Col1", "Col2", "Col3")
rownames(df_var) <- c("Row1", "Row2", "Row3", "Row4")
colnames(df_var)[3] <- "State"

# Adding columns and rows
df_var <- cbind(df_var, NewCol = c(TRUE, TRUE, FALSE, TRUE))
df_var2 <- rbind(df_var, data.frame(Col1 = 10, Col2 = 2, State = "CT", NewCol = TRUE))
df_var3 <- rbind(df_var, c(Col1 = 10, Col2 = 2, State = "CT", NewCol = TRUE))

df_var$Col5 <- c(4:7)

# Accessing Data Frames
df_var[[1]]
df_var$Col1
df_var[[1]][2]
df_var$Col1[2]
df_var[, 1]
df_var[, c(1, 3)]
df_var[2, c(1, 3)]
df_var[2, ]
df_var["Row2", ]


## Lists in R ##
List1 <- list(name="Fred", wife="Mary", no.children = 3, child.ages = c(4, 7, 9))
List1[[1]]
List1$name
List1[[4]][1]
List1$child.ages[1]

z <- list(batch = 3, label="Lung Cancer Patients", subtype = c("A", "B", "C", "C"))

# Concatenating lists
combinelist <- c(List1, z)
combinelist[6]
combinelist[[7]][2]

# More on Lists
list_data <- list(c("Jan", "Feb", "Mar"), 
                  matrix(c(3, 9, 5, 1, -2, 8), nrow = 2),
                  list("green", 12.3))
names(list_data) <- c("1st Quarter", "A_Matrix", "A Inner list")

list_data[4] <- "New element"
list_data[4] <- NULL
list_data[3] <- "updated element"

# Duplicate names in list
X <- list(a=1, b=2, a=3)
X$a 


## Date and Time Functions in R ##
date()
Sys.time()
Sys.Date()
class(date())
class(Sys.Date())
class(Sys.time())


#########################################################################
# Reading Data and Basic Statistics
#########################################################################
# bp <- read.csv("C:\Stat_Computing_II\bp.obese.csv")
# sapply(bp, mean, na.rm = TRUE)
# summary(bp)
# fivenum(bp$obese)

# library(Hmisc)
# describe(bp)
# library(pastecs)
# stat.desc(bp)
# library(psych)
# describe(bp)

## 2-Way Frequency Table
A <- factor(x = c("Male", "Female", "Female", "Male", "Female", "Male"), 
            levels = c("Male", "Female"))
B <- factor(x = c("A", "A", "B", "A", "B", "B"), levels = c("A", "B"))

mytable <- table(A, B)
mytable 
margin.table(mytable, 1) 
margin.table(mytable, 2) 
prop.table(mytable) 
prop.table(mytable, 1) 
prop.table(mytable, 2) 


#########################################################################
# LECTURE 2: Importing and Managing Data
#########################################################################

### Importing Data from Text ###
# vaccine <- read.table("E:\Computing 2\Lecture Slides 2\Vaccine.txt", header = T, sep = "	", dec = ".", as.is=F)

### Importing Data from Excel ###
# library("readxl")
# excel_data <- read_excel("E:\Computing 2\Lecture Slides 2\Excel_Lecture Slides 2_data.xlsx", sheet = "lecture_2_data")
# excel_data2 <- read_excel("E:\Computing 2\Lecture Slides 2\Excel_Lecture Slides 2_data.xlsx", sheet = 1)

# Reading all Sheets using customized function
# my_data111 <- read_excel("E:\Computing 2\Lecture Slides 2\Book1.xlsx") 
# sheet_names <- excel_sheets("E:\Computing 2\Lecture Slides 2\Book1.xlsx") 
# list_all <- lapply(sheet_names, function(x) { 
#   as.data.frame(read_excel("E:\Computing 2\Lecture Slides 2\Book1.xlsx", sheet = x)) 
# })
# names(list_all) <- sheet_names

# Using xlsx package
# library("xlsx")
# excel_data3 <- read.xlsx("E:\Computing 2\Lecture Slides 2\Excel_Lecture Slides 2_data.xlsx", sheetName="lecture 2 data")

### Importing Data from SPSS ###
# library(haven)
# int <- read_spss("E:\Computing 2\Lecture Slides 2\international.sav", user_na = F)
# int2 <- read_sav("E:\Computing 2\Lecture Slides 2\international.sav", encoding = NULL, user_na = FALSE)

# library(foreign)
# int <- read.spss("E:\Computing 2\Lecture Slides 2\international.sav", user_na = F)

# Exporting Data in SPSS format
# write.foreign(int, "E:\Computing 2\Lecture Slides 2\int.txt", "E:\Computing 2\Lecture Slides 2\int.sps", package="SPSS")

### Importing Data from STATA ###
# library(haven)
# florida <- read_dta("E:\Computing 2\Lecture Slides 2\florida.dta", encoding = NULL)
# florida2 <- read_stata("E:\Computing 2\Lecture Slides 2\florida.dta", encoding = NULL)

# library(foreign)
# florida3 <- read.dta("E:\Computing 2\Lecture Slides 2\florida.dta")
# write.dta(florida3, "E:\Computing 2\Lecture Slides 2\florida.dta")

### Importing Data from SAS ###
# library(haven)
# mm <- read_sas("E:\Computing 2\Lecture Slides 2\MM.sas7bdat", catalog_file = NULL, encoding = NULL)

# library(sas7bdat)
# mm1 <- read.sas7bdat("E:\Computing 2\Lecture Slides 2\MM.sas7bdat")

### Importing Data From Web/URL ###
# dataurl <- read.csv('https://raw.githubusercontent.com/Statology/Miscellaneous/main/basketball_data.csv')
# library(data.table)
# dataurl2 <- fread('https://raw.githubusercontent.com/Statology/Miscellaneous/main/basketball_data.csv')
# library(readr)
# dataurl3 <- read_csv('https://raw.githubusercontent.com/Statology/Miscellaneous/main/basketball_data.csv')


#########################################################################
# Data Manipulation & Recoding: Practice
#########################################################################

# dat <- read.csv("E:\Computing 2\Lecture Slides 2\practice_data1.csv", header = T, as.is=T)
# dat2 <- read.table("E:\Computing 2\Lecture Slides 2\practice_data1.csv", header = T, as.is=T)

# Missing values (NA) practice
x <- rep(NA, 3)
class(x)
x <- c(NA, 1, NA, 3, 4)
x * 2
mean(x)
mean(x, na.rm = TRUE)
is.na(x)
which(is.na(x))
which(!is.na(x))
Index <- which(!is.na(x))
x[Index]
x[!is.na(x)]

## Recoding Data
# bin.sex <- ifelse(dat$sex=="F", 1, 0)
x <- c(1, 3, 7, 9)
x > 3
x == 3
# bin.age <- ifelse(dat$age < 50, 0, 1)

# Recoding from 'test' data
test <- read.table(header = T, text='
subject sex control cond1 cond2
1 M 7.9 12.3 10.7
2 F 6.3 10.6 11.1
3 F 9.5 13.1 13.8
4 M 11.5 13.4 12.9
5 F 10.5 7.8 11.0
6 F 13.2 9.5 10.1
7 F 11.5 12.2 14.8
8 M 11.5 15.4 12.9')

# library(plyr)
# test$scode <- revalue(test$sex, c("M"="1", "F"="2"))
# test$scode2 <- mapvalues(test$sex, from = c("M", "F"), to = c("1","2"))

test$scode3[test$sex == "M"] <- "1"
test$scode3[test$sex == "F"] <- "2"
test$scode3 <- factor(test$scode3)

test$category[test$control < 7] <- "low"
test$category[test$control >= 7] <- "high"
test$category <- factor(test$category)

# Recoding Age Categories
# dat$agecat[dat$age >= 20 & dat$age <= 38] <- "young"
# dat$agecat[dat$age > 38 & dat$age <= 55] <- "Middle Aged"
# dat$agecat[dat$age > 55 & dat$age <= 72] <- "Elder"
# dat$agecat[dat$age > 72 & dat$age <= 90] <- "Old"
# dat$agecat <- factor(dat$agecat)


#########################################################################
# Merging and Exporting Data
#########################################################################

# Create origin dataframe
producers <- data.frame(
  surname = c("Spielberg", "Scorsese", "Hitchcock", "Tarantino", "Polanski"),
  nationality = c("US", "US", "UK", "US", "Poland"),
  stringsAsFactors = FALSE
)

# Create destination dataframe
movies <- data.frame(
  surname = c("Spielberg", "Scorsese", "Hitchcock", "Hitchcock", "Spielberg", "Tarantino", "Polanski"),
  title = c("Super 8", "Taxi Driver", "Psycho", "North by Northwest", "Catch Me If You Can", "Reservoir Dogs", "Chinatown"),
  budget = c(45, 5, 8, 12, 52, 2, 6),
  stringsAsFactors = FALSE
)

# Merge two datasets
m1 <- merge(producers, movies, by.x = "surname")
m1
dim(m1)

# Export data to TXT file
# write.table(dat, "dat.txt", quote = F, row.names = F, col.names = T, sep = "	")

# Export data to CSV file
# write.csv(dat, file = "dat.csv", row.names = F)

# Save an object to a file (.rds/.rda)
# saveRDS(dat, file = "dat.rds")

# Restore the object
# dat <- readRDS(file = "dat.rds")

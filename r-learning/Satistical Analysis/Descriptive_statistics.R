# Descriptive Statistics : Summarizing data distribution.
# installation of necessary packages
install.packages(c("psych", "Hmisc", "janitor "))
install.packages("janitor")
# call libraries
library(psych)
library(Hmisc)
library(janitor)

# Read csv Data
data <- read.csv("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv")
head(data)

# create a data frame
d<-data.frame(data) # for more checkout data frame 
head(d)

# clean names
d<-d %>%
  clean_names(case = "title") # only the first letter of names will be capital letter

d<-clean_names(d) # clean names to lowercase and clean them.
View(d)
# summary statistics

summary(d)

# common descriptive functions
range(d$sepal_length)

mean(d$sepal_length)

min(d$sepal_length)

max(d$sepal_length)

## if missing value include
mean(d$sepal_length,na.rm = T) # ignore the missing na values

quantile(d$sepal_length,probs = 0.025)

quantile(d$sepal_length,probs =seq(0,1,0.25)) # divide the data distribution with percentile

## confidence intervals
mean(d$sepal_length)+1.96*(d$sepal_length)/sqrt(200)

### Table() function :It is commonly used for categorical data to summarize frequencies.
#Counts frequencies ,Works with vectors/factors
table(d$sepal_width) 

# operation
range(d$sepal_width)
table(d$sepal_width>3.1)

# chisq.test : the chi square test
##Tests whether observed frequencies match expected frequencies (goodness-of-fit).

## types of it 
# Chi-Square Test of Independence:  checks if two categorical variables are related.

# Chi-Square Goodness-of-Fit Test : Checks if observed frequencies match expected frequencies.

# ##Create a contingency table
deta <- matrix(c(40, 30, 20, 30), nrow = 2)
rownames(deta) <- c("Male", "Female")
colnames(deta) <- c("Yes", "No")

deta
# Perform the test
result <- chisq.test(deta)
print(result)

# p- values :Indicates if the association is statistically significant.
##Interpretation

#If the p-value is low (e.g., < 0.05), there is a significant association between the variables.
#If the p-value is high (e.g., ≥ 0.05), there is no significant association.

### Describe
psych::describe(d)# using describe from pysh package

# describe using Hmisc package
Hmisc::describe(d)

## using tapply() function for calculating descriptive statistics (like mean,sd,variance,bias,missing...)
#tapply(X, INDEX, FUN, ...)
## x is vector 
## index : a factor or list of factors defining the groups
## fun : apply function like mean, sum, length

tapply(d$sepal_length,d$sepal_width, mean)
tapply(d$sepal_length,list(d$sepal_width <3.0), mean,na.rm=T)


tapply(d) #It is commonly used for splitting data into groups

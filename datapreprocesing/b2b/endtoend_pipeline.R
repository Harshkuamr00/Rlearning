library(dplyr)
library(tidyr)
library(ggplot2)
library(zoo)
install.packages("caret")
library(caret)
data<-read.csv('/home/martix/Coding/R-programing/datapreprocesing/b2b/loan.csv')

#summary of the data
head(data)
str(data)

summary(data)
## checck any outlier here
boxplot(data$Credit_History,na.rm=T)
boxplot(data$Loan_Amount_Term,na.rm=T)



Q1<-quantile(data$Credit_History,0.75,na.rm =T)
Q3<-quantile(data$Credit_History,0.25,na.rm = T)

IQR<-Q3-Q1

lower_bound<-Q1-1.5*IQR
upper_bound<-Q3+1.5*IQR

outliers<-data$Credit_History[data$Credit_History<lower_bound | data$Credit_History>upper_bound]
outliers



colSums(is.na(data))
## outliers in loan amount
make_own<-function(data){boxplot(data$LoanAmount)
  q1<-quantile(data$LoanAmount,0.25,na.rm = T)
  q3<-quantile(data$LoanAmount,0.75,na.rm=T)
  
  Sub<- q3-q1
  
  upper<-q1+1.5*Sub
  lower<-q3-1.5*Sub
  
  outliers_loanamg<-data$LoanAmount[data$LoanAmount<lower | data$LoanAmount>upper]}



print(paste0(outliers_loanamg))
median(data$LoanAmount,rm.na=F)

colSums(is.na(data)) ## credit history and loan amount 

data$Credit_History<-na.locf(data$Credit_History)
data$Loan_Amount_Term
# median for outliers robust for income and loan | Time-Series Variables (e.g., Repayment History, Monthly Balances) zoo na.locf  
# Categorical Variables (e.g., Loan Status, Employment Type, Region) take mode
median_values<-median(data$Loan_Amount_Term)
data$Loan_Amount_Term<-ifelse(is.na(data$Loan_Amount_Term),median_values,data$Loan_Amount_Term)

median_two<-median(data$LoanAmount)
data$LoanAmount<-ifelse(is.na(data$LoanAmount),median_two,data$LoanAmount)
re
# now convert it on numeric
summary(data)
head(data)

colSums(is.na(data))

boxplot(data$Loan_Amount_Term)
## change feature caterical to numeric and 
#binary (loan status,married ,creadit history, gender,self__employed,education) one hot encodinng make duplicate column so we did ifelse

data$Gender<-ifelse(data$Gender=="Male",1,0)
data$Married<-ifelse(data$Married=="Yes",1,0)
data$Education<-ifelse(data$Education=="Graduate",1,0)
data$Self_Employed<-ifelse(data$Self_Employed=="Yes",1,0)
data$Loan_Status<-ifelse(data$Loan_Status=="Yes",1,0)

## ordinal encoding (property_area,dependts)
nominal<-factor(data$Property_Area,levels=c("Rural","Semiurban","Urban"),ordered=T)
data$Property_Area<-as.numeric(nominal)

nominal2<-factor(data$Dependents,levels = c("0","1","2","3+"),ordered = T)
data$Dependents<-as.numeric(nominal2)

write.csv(data,"cleand_data.csv")

## check which has levels
check<-function(name){
  f1<-as.factor(name)
  return(f1)
}
check(data$Loan_ID)
check(data$Gender)
check(data$Married)
check(data$Dependents)
check(data$Education)
check(data$ApplicantIncome)
check(data$Property_Area)
check(data$Credit_History)
check(data$Loan_Status)


## standarization
para<-preProcess(data,method=c("center","scale"))
data_std<-predict(para,data)
data_std


hist(data_std$CoapplicantIncome,main = "histogram")

colnames(data)
summary(data)


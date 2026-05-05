library(dplyr)
library(tidyr)
library(ggplot2)
library(caret)
install.packages("readxl")
installed.packages("writexl")
library(readxl)

data<-read_excel('/home/martix/Coding/R-programing/datapreprocesing/b2b/car-sales-india-2024/car.xlsx')

write.csv(data,"carinfo.csv")

head(data)
str(data)
summary(data)

# handle missing values by droping
colSums(is.na(data))
data<- data %>% 
  drop_na()

# Handle outliers in numerical columns
boxplot(data$Total,main= "Boxplot of total sales")
Q1<-quantile(data$Total,0.25)
Q3<-quantile(data$Total,0.75)
IQR<-Q2-Q1
lower_bound<-Q1-1.5*IQR
high_bound<-Q3-1.5*IQR

Outliers<-data$Total[data$Total<lower_bound | data$Total>high_bound]

Outliers
data$Total[data$Total < lower_bound] <- lower_bound
data$Total[data$Total > high_bound] <- high_bound

lower_bound
high_bound

# standardize numerical column
perprocess_para<-preProcess(data,method =c("center","scale") )
car_datastd<-predict(perprocess_para,data)

car_datastd

# Convert categorical variables to factors
data <-data %>%
  mutate(Segment = as.factor(Segment),`Body Type`=as.factor(`Body Type`))

data$February<-as.numeric(data$February)

## check caterigar value
character_col<-sapply(data,is.character)
character_col

# Create new features if needed
data <-data %>%
  mutate(Average.Monthly.Sales = Total / 12)

hist(data$Average.Monthly.Sales)




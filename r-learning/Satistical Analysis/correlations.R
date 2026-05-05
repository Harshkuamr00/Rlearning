## correlation in R programing

## it measure the intensity of the relationship between the two variables.
##  measure the strength and direction of a linear relation b/w two numeric variables

## common method is : Pearson correlation correlation coefficient , which ranges from -1 to 1
## where 1 : perfect positive linear relationship
## -1 : -ve linear relationship
## 0 : no linear relationship

## syntax
#cor(x, y = NULL, method = c("pearson", "kendall", "spearman"))





# load the csv
data<-read.csv("/home/martix/Coding/R-programing/r/datasets/waterquality.csv",encoding = "latin1")


head(data)
str(data)

## select the numeric column and clean the data
library(dplyr)
colSums(is.na(data)) ## figure out which column had missing value
View(data)

#option 1
data1<-na.omit(data) # remove rows with missing values but it reduce the obs

#option 2
data1 <- data %>%
  mutate(across(where(is.numeric), ~ ifelse(is.na(.), mean(., na.rm = TRUE), .)))
## fill the random number in missing values obs remains same
head(data1)

str(data1) ##2371 obs same as original dataset

numeric_data<-data1 %>% ## select numeric data
  select_if(is.numeric)
str(numeric_data)

# using cor funciton()
correlation_matrix<-cor(numeric_data,use = "complete.obs", method = "pearson") # by default method is pearson
correlation_matrix

# spearman's rank correlation coefficient (rho)
cor.test(numeric_data$pH,numeric_data$AirTemp..C.,method = "spearman")

# kedall's tau is the same as for pearson's r and spearman's rho
cor.test(numeric_data$WaterTemp..C.,numeric_data$pH,method = "kendall")

## uderstand with simple examples
cor.test(c(1,2,4,5,7),c(1,2,4,5,7),method = "pearson") # 1 strong +ve Means perfect linear relationship
cor.test(c(1,2,4,5,7),c(1,2,4,5,7),method = "spearman") # +1
cor.test(c(1,2,4,5,7),c(1,2,4,5,7),method = "kendall") # +1
cor.test(c(1,2,4,5,7),c(1,2,4,5,12),method = "pearson") # 0.9 means strong +ve correlation
cor.test(c(1,2,4,5,7),c(1,2,4,5,12),method = "spearman") #+1 cor.test(c(1,2,4,23,4),c(1,2,4,5,12),method = "kendall") # 0.7 moderate +ve correlation


## matrix of correlation with significance levels
library(Hmisc)
rcorr(as.matrix(numeric_data), type="pearson") # type can be pearson or spearman
rcorr(as.matrix(numeric_data), type='spearman') # data should be matrix

#### IQ score and hours weekly watching tv 
# Create data:

iq<- c(86, 97, 99, 100, 101, 103, 106, 110, 112, 113)
tv<- c(2, 20, 28, 27, 50, 29, 7, 17, 6, 12)

# Correlation test:
cor.test(iq, tv, method="pearson") # -0.07 means -ve linear relationship 
cor.test(iq, tv, method='spearman')  # -0.1
cor.test(iq, tv, method='kendal') # -0.1

# that means there is no significant correlation was found on iq score and tv watching


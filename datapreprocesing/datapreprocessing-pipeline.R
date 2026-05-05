load_library<-function(){
  library(dplyr)
  library(caret)
  library(ggplot2)
}
load_data<-function(file_path){
  data<-read.csv(file_path)
  return(data)
}
data_summary<-function(){
  print(sapply(data,class))
  print(head(data))
  print(summary(data))
  print(str(data))
  print(colSums(is.na(data)))
}
## outliers detect
outliers_detection<-function(data,column){
  Q1<--quantile(column,0.25,na.rm=T)
  Q3<-quantile(column,0.75,na.rm=T)
  
  IQR<-Q3-Q1
  lower_bound<-Q1-1.5*IQR
  upper_bound<-Q3-1.5*IQR
  
  outliers<-column[column<lower_bound | column >upper_bound]
  return(outliers)
}
# Handle outliers in a column
handle_outliers <- function(data, column_name, method = "median") {
  if (method == "median") {
    median_value <- median(data[[column_name]], na.rm = TRUE)
    data[[column_name]] <- ifelse(is.na(data[[column_name]]), median_value, data[[column_name]])
  } else if (method == "locf") {
    data[[column_name]] <- na.locf(data[[column_name]])
  }
  return(data)
}
## missing value interpreted
handle_missing_val <- function(data, column_name, method = "median") {
  if (method == "median") {
    median_value <- median(data[[column_name]], na.rm = TRUE)
    data[[column_name]] <- ifelse(is.na(data[[column_name]]), median_value, data[[column_name]])
  } else if (method == "mean") {
    mean_value <- mean(data[[column_name]], na.rm = TRUE)
    data[[column_name]] <- ifelse(is.na(data[[column_name]]), mean_value, data[[column_name]])
  } else if (method == "mode") {
    freq_table <- table(data[[column_name]])
    mode_value <- as.numeric(names(freq_table)[which.max(freq_table)])
    data[[column_name]] <- ifelse(is.na(data[[column_name]]), mode_value, data[[column_name]])
  }
  return(data)
}
## feature encoding
binary_encode <- function(data, column_name) {
  data[[column_name]] <- ifelse(data[[column_name]] == levels(factor(data[[column_name]]))[1], 1, 0)
  return(data)
}
ordinal_encode <- function(data, column_name, levels) {
  data[[column_name]] <- factor(data[[column_name]], levels = levels, ordered = TRUE)
  data[[column_name]] <- as.numeric(data[[column_name]])
  return(data)
}
## standardization
standardization_data<-function(data){
  prepos<-preProcess(data,method=c("centre","scale"))
  data_std<-predict(prepos,data)
  return(data)
}
## EDA Visualization
plot_boxplot<-function(data,column_name){
  boxplot(data[[column_name]],na.rm=T,main=paste0("Boxplot of",column_name))
  
}
plot_hist<-function(data,column_data){
  hist(data[[column_data]],main=paste0("Histogram ",column_data))
}
main<-function(){
  load_library()
  file_path<-'/home/martix/Coding/R-programing/datapreprocesing/b2b/loan-recovery.csv'
  data<-load_data(file_path)
  
  data_summary()
  outliers_detection(data, data$Loan_Amount)
  handle_outliers(data, data$Loan_Amount)
  handle_missing_val(data, data$Loan_Amount, method = "median")
  binary_encode(data, data$Gender)
  binary_encode(data, data$Employment_Type)
  binary_encode(data, data$Loan_Type)
  ordinal_encode(data, data$Payment_History,levels = c("On-Time","Delayed","Missed"))
  standardization_data(data)
  plot_boxplot(data, data$Loan_Amount)
  plot_boxplot(data, data$Loan_Tenure)
  plot_boxplot(data, data$Interest_Rate)
  plot_boxplot(data, data$Num_Dependents)
  plot_hist(data, data$Monthly_Income)
  plot_hist(data, data$Monthly_EMI)
  
  
  
}
main()
as.factor(data$Payment_History)




# get current directory
getwd()

### change working directory
setwd("/home/martix/Coding/R-programing")

getwd()

ls() # function shows defined data sets and functions

rm(list = ls()) # remove everyting in the working environment (only apply it when it is necessary)

### select path:
file.path()
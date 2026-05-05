## data visualization

# install library
# load it
# plot it

installed.packages("datasets")
head(datasets::airquality)
g1=data("airquality")
plot(airquality)

## differance between Datasets and MASS
# both are package but differance porpose 
# like datasets package is a base R package comes pre-installed,no function here

## MASS part of modern applied statistics with S suite, provide function and datasests for advance statistical modeling

library(MASS)
data(survey)
head(survey)
str(survey)
## to avoid waring plot numeric values
## scatter plot like regression
plot(survey$Wr.Hnd,survey$NW.Hnd,
     xlab = "writing Hand Span(cm)",
     ylab = "NOn-writting Hand Span(cm)",
     main = "Hand Span Comparision")

## plot in histogram
hist(survey$Age,breaks = 100,density = 1,
     main = "distrubution of AGE",
     xlab = "Age")

## plot in boxplot they plot cateriger value of non numeric value barplot
boxplot(Height ~ Sex,
        data = survey,
        main = "Height by Sex",
        xlab = "sex",
        ylab = "Height")

head(survey)
## like we have to count the Writien hand how much right and how much left 
# numeric data
count_function=function(){
  count<-table(survey$W.Hnd)
  plot(count,
       main = "number of right and left writien hand",
       xlab = "Sex",
       ylab = "Count")
  most_writtenHands<-names(which.max(count))
  max_count<-max(count)
  cat("number of hand writen span :",max_count,"\n")
  cat("max number of hand written by:",most_writtenHands,"\n")
  
}
count_function()


##cat()For custom messages, mixing text and variables, or suppressing quotes.
##print()For displaying R objects (like vectors, lists, data frames) as-is


##now categorical data 
is.numeric(survey$Sex)
head(survey)
data(survey)
sex=table(survey$Sex)
sex
barplot(sex,
        main = "no of male and female",
        xlab = "sex",
        ylab = "fequency")

cat("no of male:",sex[-1],"\n")
cat("no of female:",sex[1],"\n")

# There differnent types of data visualization 
# base graphics
head(MASS::UScereal)
suger<-UScereal$sugars
calories<-UScereal$calories
plot(suger,calories,
     main = "plot sugar and caleris")

## grid graphics based plot we build by own from skertch u say

library(grid)
pushViewport(plotViewport())
pushViewport(dataViewport(suger,calories))
grid.rect()
grid.xaxis()
grid.yaxis()
grid.points(suger,calories)
grid.text("sugar",x=unit(-3,"lines"),rot=90)
grid.text("calories",y=unit(0.5,"points"),rot=90)
popViewport(2)

# ggplot2 used to plot different plot it is package of tidyr buil-in R 
install.packages("tidyverse")

install.packages("ggplot2")

library(ggplot2)
head(mpg)
data(mpg)
ggplot(mpg)+geom_bar(aes(x=class))

## more info as save in its odt file

## line graphh -> omitted straighht line used for series of data points
# geom_line()
library(tidyverse)
head(Orange)
tree <- filter(Orange, Tree == 1)

ggplot(tree, aes(x = age, y = circumference)) +
  geom_line()

## pie chart for different products
## create data for graph
## random in vector
number=1:100
random=sample(number,size=10)
print(random)

## same but u want to allow same elements to be selected more then once
random_sample=sample(random,size=10,replace = T)
random_sample

## random in data frame
# Using the built-in iris dataset
random_rows <- iris[sample(nrow(iris), size = 10, replace = FALSE), ]

# Print the result
print(random_rows)

### make pie chart for random data
no_of_items=sample(number,size=5)
items=c("soap","detergent","oil","shampoo","honey")
price=sample(number,size=5,replace = T)
store=data.frame(no_of_items,
                 items,
                 price)
pie_labels=paste("(",store$items, ":", store$price, ")", sep = "")

pie_labels
pie(no_of_items,pie_labels,
    main = "no of items in a store",
    col = rainbow(length(no_of_items)))

## 3d pie chart
## get the library
install.packages("plotrix")
library(plotrix)
pie3D(
  store$no_of_items,
  labels = pie_labels,
  main = "Store Items (3D Pie Chart)",
  col = rainbow(length(store$no_of_items)),
  explode = 0.1  # Optional: Explode slices for emphasis
)

## implementation of ggplot2 libraray to plot graphics
library(ggplot2)
## basic sturcture ggplot( dataframe,mapping=ases(mapping))+<geom_function()
#let take our previous example
## prepare the data
set.seed(123) # for randomnase reproductivity


## bar plot (no of items vs items)
ggplot(store, aes(x = items, y = no_of_items, fill = items)) +
  geom_bar(stat = "identity") +
  labs(title = "Number of Items in Store", x = "Item", y = "Number of Items") +
  theme_minimal()

## bar plot ( price by item)
ggplot(store, aes(x = items, y = price))+
  geom_bar(stat = "identity")+
  labs(title = "price by item",x = "item",y = "price")+
  theme_minimal()

## scatter plot (price vs no of items)
ggplot(store,aes(x=no_of_items,y=price,fill=no_of_items))+
  geom_point(size=5)+
  labs(title = "price vs no of items", x = "number of items",y="prices")+
  theme_minimal()

## pie chart: proportion of items
ggplot(store, aes(x="",y=no_of_items,fill = items))+
  geom_bar(stat = "identity",width = 1)+
  coord_polar("y",start=0)+
  labs(title = "items in store")+
  theme_void()

## box plot : price distribution
ggplot(store, aes(x=items,y=price,fill=items))+
  geom_boxplot()+
  labs(title = "price distribution by items",x="items", y="price")+
  theme_minimal()

## line plot (price vs items)
store$items <- factor(store$items, levels = store$items[order(store$price)])
ggplot(store, aes(x = items, y = price, group = 1, color = items)) +
  geom_line() +
  geom_point(size = 3) +
  labs(title = "Price Trend by Item", x = "Item", y = "Price") +
  theme_minimal()


## density plot: price distribtution
ggplot(store, aes(x = price, fill = items)) +
  geom_density(alpha = 0.5) +
  labs(title = "Price Distribution by Item", x = "Price", y = "Density") +
  theme_minimal()

## Faceted Bar (number of items and price)
library(tidyr)
store_long <- pivot_longer(store, cols = c(no_of_items, price), names_to = "metric", values_to = "value")

ggplot(store_long, aes(x = items, y = value, fill = items)) +
  geom_bar(stat = "identity") +
  facet_wrap(~metric, scales = "free_y") +
  labs(title = "Number of Items and Price by Item", x = "Item", y = "Value") +
  theme_minimal()

## bubble chart (number of items vs price)
ggplot(store, aes(x = no_of_items, y = price, size = price, color = items)) +
  geom_point(alpha = 0.7) +
  labs(title = "Number of Items vs. Price (Bubble Chart)", x = "Number of Items", y = "Price", size = "Price") +
  theme_minimal()


## heatmap (number of items and price)
ggplot(store, aes(x = items, y = "Metric", fill = no_of_items)) +
  geom_tile() +
  labs(title = "Heatmap of Number of Items by Item", x = "Item", y = "Metric") +
  theme_minimal()
## combined bar (number of items and price)
ggplot(store, aes(x = items)) +
  geom_bar(aes(y = no_of_items), stat = "identity", fill = "blue", alpha = 0.7) +
  geom_bar(aes(y = price), stat = "identity", fill = "red", alpha = 0.7, position = position_dodge()) +
  labs(title = "Number of Items and Price by Item", x = "Item", y = "Value") +
  theme_minimal()

## cutomized plot with annotations
ggplot(store, aes(x = items, y = price, label = price)) +
  geom_bar(stat = "identity", fill = "skyblue") +
  geom_text(vjust = -0.5, size = 4) +
  labs(title = "Price of Items with Annotations", x = "Item", y = "Price") +
  theme_minimal()

##Summary

#Bar plots are great for comparing categories.
#Scatter plots show relationships between numeric variables.
#Pie charts display proportions.
#Box plots visualize distributions.
#Faceted plots allow you to split data by categories.
#Bubble charts add a third dimension (size).
#Heatmaps visualize matrix-like data.
name=c(letters[1:5])
age=c(10L,20L,45L,50L,25L)
address=c("kashmir","punjab","up","mp","bihar")
df=data.frame(name,age,address)
class(df)

# other way to create a data frame
de=data.frame(Names=name,Age=age,Address=address)
str(de)

# acessing the data frame
df
df[3,2] # same column
df[[3,2]] # same
df[2,]# row 
## accessing the specific column
df["age"]
df[2]
df[c(2,2),c("age","address")]
df[c(2,4),c("age")] # particular element 

## other way
df$name[3]

# adding element to the list or df
height=c(6,5.2,6.3,7.1,8)
de$Height<-height
## other way to do it
df["height"]=height
View(de)

## use cbind and rbind function to add the row and column
de
de=cbind(de,height)
## use rbind to add row in set
tom=data.frame(name="g",age=34,address="up",height=9)
dff=rbind(df,tom)
dff

# sort or arranging in accending or decending
sort(dff$name)
order(dff$age)
## 
rank=order(dff$age)
rank

## aceding and decending
dff[order(dff$age,decreasing = TRUE),] # decending
df[order(df$height,decreasing = F),] # accending

## list of pre-loaded dataset

data()
data("AirPassengers")
head("AirPassengers")
data("iris")
head(iris)
View(state.x77)
View(USPersonalExpenditure)
tail(USPersonalExpenditure)

## check the statistical summary of a dataset 
summary(iris)


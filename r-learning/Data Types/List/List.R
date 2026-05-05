# list 
test = list("hello",1,2L,10.4,T)

# check 
is.list(test)

## assign object to names
names(test)=c("char","numeric","Integer","numeric","logical")

## accesing element of list
test[[2]]

## while doing assign by name afer the making list you can this one
name.category=list(product="music tracks",count=100,rating=10)

## to show the list elements 
str(test)

## adding list to list
adding=list(names=name.category,value=test)


## accessing by different methods
adding[[2]]
adding$names
adding[["names"]]


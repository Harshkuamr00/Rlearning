## function 
### structure 
''' function = function(arg1,arg2){
function body
}'''

x<-200
y<-'harsh'
print(paste0(y," has ",x," no of mongos ",sep=' '))

## example 

printHello=function(){
  print("hello there!")
}
printHello()

square<- function(a){
  for(i in 1:a){
    b<-i^2
  }
  #b<-a*a
    print(b)
}
square(10)

## adding vector 
addnum=function(b,c){
  print(b+c)
}

addnum(c(10,20,30),5)

## assign the variable
helloname=function(name='martix'){
  print(paste('hello',name))
  
}
helloname("sadnfdf")

## function without argument
fun1=function(){"hi"}
fun1()

## return vaLUE from function
fulname=function(name,title){
  return(paste(name,' ',title))
}

fulname('sachin','takur')

## inbulit function
dis=rnorm(100,mean=0,sd=1) # 0 
mean(dis)
hist(dis)
## to get more information
?hist

### we could provide argument to function by position
hist(dis,breaks = 10) # breaks no of data distribute 

## create our own function to explonation
explonate=function(x,power)
{
  hist(x^power)
}
explonate(dis,2)

## using named argument (and passing any other arguments)

expovalue=function(x,power,...){
  hist(x^power,...)
}
expovalue(dis,3, breaks = 50)

## passing logical argument
expivalue=function(x,exp=2,hist=F,...){
  if(hist==F){
    hist(x^exp)
    x^exp
  }else{
    x^exp
  }
}

expivalue(dis,hist = T)
expivalue(dis)


## function and flow controls
### scope of a variable in a function
v<- "global variable"
stuff="global stuff"

fun=function(...){
  
  v="local variable"
  stuff<<- "local stuff"
  print(v)
  print(stuff)
}
print(v)
print(stuff)
fun(v)
fun(stuff)

## create a function to find final amount to be paid by a cus
## adding 20% tax to be purchased amount.
amg<-function(x){
  finalamg<-x+x*(20/100)
  return(paste("Final amount is :",' ',finalamg))
}
amg(100)

amt1<-function(amt){
  if(amt>0) famt=amt+amt*(20/100)
  if(amt<=0) famt= amt
  return(famt)
}
amt1(10)
amt1(0)

## check the argument and the body of a function
args(amt1)
body(amt1)

## example to understand the scope
y<-20
f1=function(x){
  y=10
  g1=function(x){
    y+(x*x)
  }
  g1(x)
  
}
f1(10)

#----------
g2=function(x){
  y+(x*x)
  
}
f2<-function(x){
  y=10
  g2(x)
}
f2(10)

## example 1
status <- function(marks){
  result=NULL
  if(marks>50){
    result="pass"
  message("You are pass with"," ",marks)
    
  }else{ print(paste("Your marks below 50 fail"))}
  
}
status(20)
status(60)


### make vote function
### make name converter into upper case above l3n 0f 5 words
### example to calculate bonus if experiance 5 you can increment 10 percentange else 5%
### example for multiple condition & multiple actions kids, adult, senior

#------------------using switch function---------------
## return value match with the first argument
## first argument should be a character

## example to return hra ammount based on citites

hra<-function(city){
  hra_amt=switch(toupper(city),
           BLR=7500,
           MUM=1000,
           DEL=8000,
           CHN=7500,
  )
  return(hra_amt)
}

hra("MUM")
hra("DEL")
hra("CHN")
hra("blr")


## example to return the salary band 
salary_range<-function(band){
  range<-switch(toupper(band),
                L1="10000-15000",
                L2="20000-30000",
                L3="50000-56000"
  )
  return(range)
}
salary_range("l1")
salary_range("B1")


### ------------------using Repeat in R-------------
time<-15
repeat{
  message("Hello my friend")
  if(time>=20) break
  time=time+1
}

### some more examples

sqr<-function(n){
  repeat{
    square=n*n
    message("the square is ",square)
    if(square>=100) break
    n=n+1
  }
  return(n)
}
sqr(11)


# R supports built in function
## like seq(), sort(), rev(),append()

testn=seq(0,50,by=2)
testn

v=c(testn)
sort(v)

## reverse
rev(v)

## append to combine of object
v=append(c(10,20,30,40),v)
v


## some of the other like
abs(v)
sqrt(v)
sum(v)
floor(v)
?floor # rounding of number 
exp(v)
mean(v)
## regular expression check wheather it is not
grepl(20,v) # check the value by logical value pattern was found or not
grep(50,v) # return index value of the matching pattern

# -----------factors in R----------




# time stamp
Sys.Date()

## working with timestamp
today<- Sys.Date()
today

## yyyy-mm-dd
as.Date("1990-02-23")

## using format
# %b month 
# %d day
# %y year

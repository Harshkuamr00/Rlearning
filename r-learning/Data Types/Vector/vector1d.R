# vector 
# similar set of sequance of data elements 
# use c() argument for that

# values stroes in vector all type of class of object can stores
a=c(TRUE,FALSE) # we can use <- or = to assign
b<-c(T,F)
c<-c(1,2,34)
d<-c(1L,2L)
e<-c("dannyy","rols")

# concatenating the values (type casting)
mixed<-c(a,b,c,d,e)

# data types of different vectors can be returned by the function class
## one dimensional objects
### integer vector
num=1:20
class(num)

## numeric vector
num2<-c(1:10,5.3)

## character vector
num3=letters[1:20]
class(num3)

## factor vector
num4=as.factor(num3)

# experimental
x<-vector("character",length = 10)


# for 2d vector we will disccus later on , it is refer to matrix

## mixing object
### there are occasions when different classes of R object get mixed together like we did before intenstionaly it may happen accidently or intenstionaly
z=c(1.3,"b") # class is char
y=c(T,4) # numeric
w=c("b",F) # char

# imp : vector element have same class different class in a vector is not allowed , list say i got it

# typecasting or concatasion
s=1:10
class(s)
u=as.numeric(s)
m=as.logical(s)
l=as.character(s)
o=as.integer(s)

# char is not convert to any data type 

## Attributes
## r object have attributes (metadata for object)
## Example of R object attributes (named , dimensions....)
## not all r object contain attributes , in which case the attributes() function return NULL.

g=4
attributes(g)
h=length(l)
attributes(l)


## example of print formating or vector
v<-c(1,2,4,5,5)
n<-c("hase","map","two")
n
v
class(v)

print(paste(n,v,sep='-'))



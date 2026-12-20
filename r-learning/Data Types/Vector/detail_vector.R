#handling NA values in vectors

o=c(10,20,30,40,NA,50)

name=c("mon","tue","wed","thrus","fri","sat")

o+5

newo=c(5,10)
newo
## addition vector
o+newo

#creating subset of vector

firsto=o[1:2]
l=length(firsto)
l
v1=o[(l-1):1]
v2=o[(l-2):1]

v3=o[l:1]

## extract all the values below 20
o<30
o>30
o[o<30]
na.omit(o[o<30])

# to find the order details that are multiple of 3
(o%%3)==0
o[(o%%3)==0]


## operations
sum(o)# it return NA becauses there is NA value in the order detail vector
# use na.rm to remove the NA value
sumi=sum(o,na.rm = T)
sumi
m=mean(o,na.rm = T)
mi=min(o,na.rm = T)
## use sd for standard deviation , sqrt for square



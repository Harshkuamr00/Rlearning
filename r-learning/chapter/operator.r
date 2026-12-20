#operator

# arithmetic operators
a<-c(20,10,29)
b<-sample(1:10,3)

a+b
a/b
a-b
a*b
a%%b

## logical operator
a<b
a<=b
a>b
a==b

# special operator
a %in% b


# loops

seqance<-c(1:10)
for (i in seqance){
  for (o in seqance){
    print(paste(i,",",o))
  }
}

letter<-"Z"
l<-"A"
while (l!=letter) {
  print(l)
  letter_pos<-which(l==LETTERS)
  l<-LETTERS[letter_pos+1]
  
}


name = c("harsh","gemini","vipin")
special_character=sample(letters[1:3])
age<-sample(18:20,3)
address<- c("rajasthan","haryana","punjab")

df<-data.frame(name,special_character,age,address)
View(df)
df

df[3]
df[c(1,1),c('age')]

hight<-sample(20:25,3)
#adding new column
df$hight<-hight
df

city<-c("kekri","latur","dolakpur")

df<-cbind(df,city)
df

# rbind for row
tom<-data.frame(name="yo yo",age=22,special_character="e",address="kerela",hight=12,city="kanpur")
df<-rbind(df,tom)
df

sort(df$name)
order(df$name)

# factor
gender <-c("trans","male","female","trans","male","female","trans")
gender<-as.factor(gender)

gender

# rename levels
levels(gender)

nlevels(gender)
levels(gender) <-c("M","F","T")
levels(gender)

as.numeric(gender)

# list 
m<-list("yo",1,1.3,10L,T)

names(m)<-c("Str","Integer","Float","Integer","Boolean")
m
m[2]
m[[2]]


name_category=list(product="yy",count=10L,ranting=3.4)
name_category

# matrix 
new<- (matrix(20:30,ncol=2,byrow = T))
new


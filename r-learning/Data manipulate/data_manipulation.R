## data manipulation in r
### using dplyr package 

install.packages("dplyr")
library(dplyr)
install.packages('nycflights13')
library(nycflights13)
View(flights)
head(flights)

## filter
View(filter(flights,month==4))
head(filter(flights,day==3,month==7))

## or and operator

f1=filter(flights,day==1 & origin=='LGA')
f2=filter(flights,,day==1,month==6,flights$origin=='JFK')
head(f2)
## slice() allows u-s to select row by position
slice(flights,1:5) # show entrie of 5 column
slice(flights,10:20)

## mutate() is used to add new column
head(flights)

flight_delay=mutate(flights,overall_delay=dep_delay-flights$arr_delay)
head(flight_delay)


## transmute() which is show only new column
flight_delay=transmute(flights,overall_delay=dep_delay-flights$arr_delay)
View(flight_delay)


## sumarise() used to get describe statistics
f3<-summarise(flights,avg_air_time=mean(flights$arr_time,na.rm=T))
summarise(flights,regular_air_time=mode(flights$arr_time))

f4<-mutate(flights,f3)
View(f4)

## do some operation like mode , sum, sd 

## group by calculation using grouping
head(mtcars)
View(mtcars)
by_gear<-mtcars %>% group_by(gear)
by_gear
View(by_gear)

a=summarise(by_gear,gear1=sum(gear),gear2=mean(gear))
a

## sample_n() and sample_frac for creating samples
sample_n(flights,20) # genrate 20 random column into the data
sample_frac(mtcars,0.2) ## split the datatsets in training set and testing set

## arrange() used to sort dataset
View(arrange(flights,arr_time))


## usages of pipe operator %>%
df<- mtcars
df

## Nesting 
result=arrange(sample_n(filter(df,mpg<20,size=5),desc(mpg))
View(result) # nolint


### same thing i can use in pipe operator
result= df %>% filter(mpg>20) %>% sample_n(size = 10) %>% arrange(desc(mpg))


### select()
df
df_mpg_cyl=df %>% select(mpg,hp,cyl)
head(df_mpg_cyl)


install.packages('tidyr')
library('tidyr')


### gather() it makes wide data longer
n=10
wide=data.frame(
  Id=c(1:10),
  f1=letters(1:10),
  f2=sample_n(flights$origin[1:10])
)


### spread() it makes long data wider



### separate() it slipts single column into multiple column



### unite()  it combines multiple colummns into a single column



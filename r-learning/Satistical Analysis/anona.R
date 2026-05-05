## analysis of variance (ANOVA)

## statistical method used to determine whether there are significant differences between the means of three or more groups.

## it helps you understand if at least one group is different from the others.

## key concepts:

###  Null Hypothesis (H₀)
### All group means are equal.

###Alternative Hypothesis (H₁)
###At least one group mean is different.

## types of ANOVA
### one way ANOVA : compare the means across one categorical variable
### two way ANOVA : compare the means across two categroical variable



# create a data
#class 1

class=rep(c("Section A","Section B","Section C","Section D","Section E"),times=4) 
Students_inclass=as.integer(runif(20,30,40)) # how no or n*n , min,max
grades=runif(20,20,70)

df=data.frame(class,Students_inclass,grades)
df

## class 2
year=as.factor(c(rep("2021",10),rep("2031",10)))
df2=data.frame(class,Students_inclass,grades,year)
df2


## visualize data:
library(ggplot2)
#boxplot(df$Students_inclass,df$grades,
  #   main = "students VS grades",
   #  xlab = "Students",
    # ylab = "grades")
ggplot(df,aes(x=df$Students_inclass,y=df$grades)) + geom_boxplot()

## one way ANOVA
#IT use to examine statistically significant differance between two sample means

df.anova<- aov(grades ~ Students_inclass,data = df)
df.anova
summary(df.anova)

## extract the p-value and f value


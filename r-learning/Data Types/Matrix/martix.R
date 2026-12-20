m=matrix(1:10,ncol = 2,nrow = 5)

# you arrange by helping function
y=matrix(1:12,ncol = 6,byro=T)
y
## rbind and cbind functions of matrix
a=cbind(1:3,4:6)
View(a)

b=rbind(1:3,4:6)
View(b)

# adding elementt in matrix
n=cbind(a,10:12)
View(n)

## naming to col and row
z=matrix(1:10,byrow = T,nrow=5)
rownames(z)=c("r1","r2","r3","r4","r5")
colnames(z)=c("c1","c2")
View(z)


## adding names by list
u=list(c("r1","r2","r3","r4","r5"),c("c1","c2"))

## letters 
t=matrix(letters[1:10],nrow=5)
t
cbind(t,z)


## deatails in martixs doing operation and other stufff

### we use martix function to create matrix

v=20:30
matrix(v)

mat1=matrix(0,3,3) # o values 3x3
str(mat1)
View(mat1)

mat2=matrix(1:10,2,5)

mat3=matrix(1:10,nrow=5,byrow=T)

## creating matrix from vector

v1=10:20
v2=20:30
v3=1:10

mat4=c(v1,v2,v3)
matrixs=matrix(mat4,byrow=T,nrow=2)
matrixs
## Function associated with matrix

nrow(z)
ncol(z)
dim(z)
rownames(z)
colnames(z)
## arthematic operation

mat1+1
mat2/2
z*5
2/z
z^2
## matrix operation
 colSums(z)
rowSums(z) 
rowMeans(z)

## adding rows and columns to a matric using rbind and cbind
str(z)
y=c(0,1,5)
str(y)
com=cbind(z,y)
rbind(z,y)
## martrix selection and indexing
student = matrix(sample(1:100,25,replace=T),nrow=5,ncol=5) # random integer
dimnames(student)=list(c("mukesh","tiger","papu","billu","gejus"),c("math","chemistry","bio","hindi","japnese"))
student
student[,1] # first column
student[,1:2] # 2x5 all col and 2 rows
student[1,] # first row
student[4,1:5] # marks of billu
### extraction of columns
student[,c(1,4)] # select specific column

### extraction of row 
student[c(2,4),] # tiger or billu
## finding billu marks in bio hindi math
student[4,c(1,3,4,5)]
student["billu",1:4]
## find the avgerage and total score of the student
student
help("apply")
apply(student,1,sum) # 1 stand for the row and 2 stand for col
apply(student,1,mean)
apply(student,2,mean)
## calculate percentage
overall_score_each=rowSums(student) ## give each total score allover subject
overall_score_each
max_total=ncol(student)*100 # give the overall score outoff

calculate_percentage=function(overall_score_each,max_total)
{
  (overall_score_each/max_total)*100
}

### if don't need the function use this
# percentage=(overall_score_each/max_total)*100
percentage_std=calculate_percentage(overall_score_each,max_total)

### we are trying result in data frame
passing_status=percentage_std>40
passing_status


result=data.frame(Total=overall_score_each,Outof=max_total,Percentage=percentage_std,Status=passing_status)
print(result)


## making report 
# we need col name , mark of each subject of student , outoff, passing marks , status , percentage


billu_score=student["billu",]
billu_table <- data.frame(
  Subject = colnames(student),
  Passing_score = 40,
  Mark_obtain = billu_score,
  Passing_status=billu_score>35
)

billu_totals=data.frame(
  Subject="Total",
  Passing_score=sum(passing_score),
  Mark_obtain=sum(billu_score),
  Passing_status=NA
  )
billu_percentage=data.frame(
  Subject="Percentage",
  Passing_score=NA,
  Mark_obtain=percentage_std["billu"],
  Passing_status="Fail"

)

billu_report <- rbind(billu_table, billu_totals,billu_percentage)
print(billu_report)

View(billu_report)

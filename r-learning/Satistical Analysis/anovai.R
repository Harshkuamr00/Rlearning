## analysis of variance (ANOVA)

### create a data
number=1:50
grade=50:100
no_of_Students_inclass=sample(number,size = 5)
class_name=c("Section A","Section B","Section C","Section D","Section E")
overall_grade=sample(grade,size = 5)

class=data.frame(class_name,
                 no_of_Students_inclass,
                 overall_grade)
class

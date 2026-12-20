ordered_factor <- factor(c("Low", "High", "Medium"), levels = c("Low", "Medium", "High"), ordered = TRUE)

ordered_factor
gender<-c("male","female","trans","male","trans","male","female","trans","male")

gender_factor<-factor(gender)
levels(gender_factor)  # View levels
nlevels(gender_factor) # Number of levels

levels(gender_factor) <- c("M", "F")  # Rename levels

gender_factor <- factor(gender_factor, levels = c(levels(gender_factor), "Other"))

gender_factor <- droplevels(gender_factor)


as.numeric(gender_factor)  # Returns integer codes
as.numeric(as.character(gender_factor))  # Returns actual values (if numeric)

data <- data.frame(
  name = c("Alice", "Bob", "Charlie"),
  gender = factor(c("Female", "Male", "Male")),
  education = factor(c("College", "High School", "PhD"), ordered = TRUE)
)

# View the data frame
print(data)


model <- lm(income ~ gender + education, data = data)
summary(model)

?lm

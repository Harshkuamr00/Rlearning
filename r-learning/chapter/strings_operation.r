library(tidyr)
library(stringr)
url<-"http://gutenberg.net.au/ebooks01/0100021.txt"
text<-readLines(url)

# filtering
textcut<-text[100: length(text)]

# sturcture -- change in all in one screen
str(text)
text_single_screen<-paste(text,collapse = " ")
text_single_screen
## str to lower
text_lower<-str_to_lower(text_single_screen)
head(text_lower)
## want titles
text_tittle<-str_to_title(text_single_screen)
head(text_tittle)

# sperate each word --filtering
text_single_word<-str_split(text_single_screen, pattern = " ")
head(text_single_word)

## single one string 
text_single_string<-str_split(text_single_screen, pattern = " ")[[1]]
head(text_single_string)

# finding patterns with grep()
text_filtering<-grep("[0-9]",text_single_string, value = T)
head(text_filtering)
## same thing with another method
text_filter<-str_subset(string = text_single_string, pattern = "[0-9]")
head(text_filter)

# string replacing
text_repalce_number_to_words<-str_replace_all(string = text_single_string, pattern = "[0-9]", replacement = "")
head(grep("[0-9]",text_repalce_number_to_words, value = T))



# delete empty words str_length()
text_single_string<-text_single_string[str_length(text_single_string)>0]

# character occurances 
table(text_single_string)[c("the","is","o\'brien","brother")]
sort(table(text_single_string)[c("the","is","o\'brien","brother")])
sort(table(text_single_string)[c("the","is","o\'brien","brother")],decreasing = T)

# word lenght 
which.max(str_length(text_single_string))
which.min(str_length(text_single_string))
hist(str_length(text_single_string), breaks = seq(1,150,10))

## wrodcloud
install.packages("wordcloud")
library(tm)       # For text cleaning
library(RColorBrewer)
library("wordcloud")


### cleaning 
text_single_screen<-str_to_lower(text_single_string)
text_clean <- gsub("[^a-zA-Z\\s]", "", text_single_screen)
words <- unlist(strsplit(text_clean, "\\s+"))

word_freq<-table(words)
word_ferq<-sort(word_freq,decreasing = T)

wordcloud(names(word_ferq),
          freq = word_ferq,
          min.freq = 5,
          max.words = 100,
          colors = brewer.pal(8,"Dark2"),
          scale = c(4,0.5))

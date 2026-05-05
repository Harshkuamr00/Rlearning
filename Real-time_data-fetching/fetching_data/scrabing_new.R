## we do web scraping

#install.packages("rvest","tm","wordcloud","dplyr","lubridate","ggplot2")
library(rvest)
library(tm)
library(wordcloud)
library(dplyr)
library(lubridate)
library(ggplot2)

## scrab new with rvest
fetch_bbc_headlines<-function(){
  url<-"https://www.bbc.com/news"
  webpage<-read_html(url)
  headlines<-webpage %>%
    html_node(".gs-c-promo-heading__title") %>%
    html_text()
  return(headlines)
}

headlines<-fetch_bbc_headlines()

## store in csv file
news_df<-tibble(
  headline<-headlines,
  date<-as.character(Sys.Date()),
  stringAsFactors<-FALSE
)

write.csv(news_df,"bbc_news_headlines.csv",row.names = FALSE)





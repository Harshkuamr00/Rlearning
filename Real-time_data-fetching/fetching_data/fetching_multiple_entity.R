library(jsonlite)
library(httr)

## fetch
fetch_name_height<-function(id){
  url<-paste0("https://swapi.dev/api/people/",id,"/")
  response<-GET(url)
  data<-content(response,"text") %>%
    fromJSON(flatten = T)
  return(data_frame(id=id,name=data$name,height=as.numeric(data$height)))
}

# extract
person1<-fetch_name_height(1)
person4<-fetch_name_height(4)

## dataframe
people_df<-rbind(person1,person4)

## print
print(people_df)


print(c(data$name,data$height))

       
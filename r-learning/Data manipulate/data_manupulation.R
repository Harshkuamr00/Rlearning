
## consumer wants only cars that has 6 cylinder and greater than 20 mpg


## lets count how many cars in the lists
count(consumer_need)

## on the demand of customer we only select the mpg, hp and wt of cars

  



knitr::opts_chunk$set
## 
kable(consumer_need)
avg_kmpl_cyl<-mtcars %>% 
  mutate(kmpl =mpg * 0.425) %>% 
  group_by(cyl) %>% 
  summarise(avg_kmpl = mean(kmpl))
head(avg_kmpl_cyl)
View(avg_kmpl_cyl)


ggplot(avg_kmpl_cyl, aes(x=factor(cyl),y=avg_kmpl,fill = factor(cyl))) +
  geom_bar(stat = "identity") +
  labs(title="Historgram of average kmpl by Cylinder")+
  theme_minimal()

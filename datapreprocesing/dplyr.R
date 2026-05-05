library(datasets)
library(dplyr)
library(tibble)
data<-datasets::mtcars
head(data)
View(data)

mtcars %>% rownames_to_column(var ='cars') %>% 
  select(model,mpg,hp,wt)

mtcars %>% filter(hp>100,wt>3.0) %>%
  select(mpg,hp,wt) %>% 
  arrange(desc(mpg))

## model names is metadata we have to make column with tibble package after u can extract
mtcars %>% rownames_to_column(var ='model_name') %>% 
  filter(hp>200,qsec>17.0) %>% 
  select(model_name)

mtcars %>% rownames_to_column(var ='model_name') %>% 
  arrange(desc(hp)) %>% 
  slice(1:10) %>% 
  select(model_name)

## find lowest hp 
mtcars %>% rownames_to_column(var ='model_name') %>% 
  arrange(hp) %>% 
  slice(1:10) %>% 
  filter(cyl == 8) %>% 
  select(model_name,hp,wt,qsec,mpg)
## make it in oder


## getting 10 values 
mtcars %>% rownames_to_column(var ='cars_name') %>% 
  filter(cyl == 8) %>% 
  arrange(hp) %>% 
  slice(1:10) %>% 
  select(cars_name,hp)

mtcars %>% rownames_to_column(var ='carsname') %>% 
  mutate(mpg_norm = (mpg /max(mpg)),
         efficiency = ifelse(mpg>20,'high','low')) %>% # absolute maximum scalling
  select(carsname,mpg,efficiency,mpg_norm)
  
## aggreate 
mtcars %>%
  group_by(cyl) %>% 
  summarise(
    avg_hp=mean(hp),
    count =n()) %>% 
  filter(count >5)
  
head(mtcars)

mtcars %>% rownames_to_column(var = 'models') %>% 
  group_by(hp) %>%
  summarise( count = n(),cars=toString(models)) %>% 
  filter(hp > 100)
    
## conditions based exercise complex
mtcars %>% 
  mutate(
    segment = case_when(
      mpg <15 & hp >200 ~ "muscle car",
      mpg > 25 ~ "economy",
      T ~ "standard"
    )
  ) %>% count(segment)

mtcars %>% 
  group_by(cyl) %>% 
  summarise(
    across(c(hp,wt,disp),mean),
    .groups = "drop"
  )

mtcars %>% rownames_to_column(var = 'models') %>% 
  group_by(cyl) %>% 
  arrange(desc(mpg)) %>% 
  slice(1:2) %>% 
  select(models,cyl,mpg)

mtcars %>% rownames_to_column(var = 'models') %>% 
  filter(am == 0) %>% 
  mutate(
    power_to_weight = hp/wt,
    status = ifelse(power_to_weight >50,'Beast','Regular')
    
  ) %>% 
  group_by(cyl) %>% 
  slice_max(power_to_weight,n=1) %>% 
  select(models,cyl,power_to_weight,status)

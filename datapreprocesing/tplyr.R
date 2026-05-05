library(datasets)
library(tidyr)
library(dplyr)
library(tibble)

mtcars %>% rownames_to_column(var ='cars') %>% 
  select(cars,mpg,hp,wt) %>% 
  str()

# create long from formate 3 variable model,metic,score
mtcars %>% rownames_to_column(var = 'models') %>% 
  select(models,mpg,hp,wt) %>% 
  pivot_longer(
    cols = c(mpg,hp,wt),
    names_to = "metic",
    values_to = "score"
  )

## used for time-series fix
library(ggplot2)

## exercise :1 visualizer

data<-mtcars %>% rownames_to_column(var = 'cars') %>% 
  select(cars,mpg,hp,qsec) %>% 
  pivot_longer(
    cols = c(mpg,hp,qsec),
    names_to = "measure",
    values_to = 'value'
  ) %>% 
  group_by(measure) %>% 
  mutate(
    norm_of_col = value/max(value)
  )
ggplot(data = data,aes(x=cars,y=norm_of_col,fill = cars)) +
  geom_bar(stat = 'identity') +
  facet_wrap(~measure,scale="free_y") +
  labs(title = "Normalized values of mpg, hp and qsec by car",
       x='car',
       y='Normalized value')+
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 90,hjust = 1))

ggplot(data, aes(x = norm_of_col, fill = measure)) +
  geom_density(alpha = 0.5) +
  labs(title = "Distribution of Normalized Values by Measure",
       x = "Normalized Value",
       y = "Density") +
  theme_minimal()

ggplot(data, aes(x = measure, y = norm_of_col, group = cars, color = cars)) +
  geom_line() +
  geom_point() +
  labs(title = "Normalized Values Across Measures by Car",
       x = "Measure",
       y = "Normalized Value") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggplot(data, aes(x = measure, y = norm_of_col, fill = measure)) +
  geom_boxplot() +
  labs(title = "Distribution of Normalized Values by Measure",
       x = "Measure",
       y = "Normalized Value") +
  theme_minimal()

## exercise : 2 
mtcars %>% 
  group_by(cyl,am) %>% 
  mutate(
    avg_mpg = mean(mpg)
  ) %>% 
  pivot_wider(
    names_from = am,
    values_from = avg_mpg
  ) %>% 
  rename("automatic"=`0`,'manual'=`1`)

## rearrange table for human understand is pivot_longer
mtcars %>% rownames_to_column(var = 'cars') %>% 
  select(cars,mpg,hp,qsec) %>% 
  pivot_longer(
    cols = c(mpg,hp,qsec),
    names_to = 'measure',
    values_to = 'value'
  ) %>% 
  filter(measure == "mpg" & value >25) %>% 
  group_by(measure) %>% 
  mutate(
    avg_value=mean(value),
    std_value=sd(value)
  )

# longer wider is for rearrange table as that we got more column and row.
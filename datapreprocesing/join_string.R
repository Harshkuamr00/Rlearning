library(tibble)
library(dplyr)
library(datasets)

# left_join example keep data and attach info where it match
my_cars<-tibble(
  mtcars %>% rownames_to_column(var = "cars") %>% 
    filter( cars %in% c("Mazda RX4", "Honda Civic","valiant"))
) %>% select(cars,cyl)

engine_sepc <-tibble(
  cyl=c(4,5,8,12),
  description=c("Economy","Mid-size","Heavy Duty","Super Car")
)

names(engine_sepc)
my_cars %>% 
  left_join(engine_sepc, by="cyl")

my_cars %>% 
  anti_join(engine_sepc, by="cyl")

print(my_cars)


library(stringr)
library(tibble)
library(dplyr)

#Here are 3 quick exercises to master the essentials: Detecting, Cleaning, and Extracting.
messy_store <- tibble(
  product = c("iPhone 15 (New)", "Samsung Galaxy S23", "iPhone 14 Pro", "Charger-USB-C"),
  price_tag = c("$999.00", "USD 850", "$1,099.50", "25 dollars")
)

messy_store %>%
  filter(str_detect(product, "iPhone"))

# The "Cleaner" (str_remove & str_replace)
messy_store %>%
  mutate(
    # Remove specific words (case sensitive!)
    clean_step1 = str_remove_all(price_tag, "USD|dollars"),
    
    # Remove symbols ($, ,). Use [] to list multiple symbols to cut.
    clean_step2 = str_remove_all(clean_step1, "[$, ]"),
    
    # Final conversion
    final_price = as.numeric(clean_step2)
  )


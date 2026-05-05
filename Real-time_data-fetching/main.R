library(httr)
library(jsonlite)

# Make a GET request to a public API
response <- GET("af672911b05c4819bb5b586f2604821d")
data <- fromJSON(rawToChar(response$content))

# Now 'data' is an R object (list or data frame)

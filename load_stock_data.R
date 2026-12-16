# Load required package
library(quantmod)

# Function to load stock data
load_stock_data <- function(file_name) {
  
  # Read stock symbols from portfolio.txt
  symbols <- readLines(file_name)
  
  # Create an empty list
  stock_list <- list()
  
  # Download stock data
  for(symbol in symbols) {
    
    cat("Downloading:", symbol, "\n")
    
    stock <- getSymbols(symbol,
                        src = "yahoo",
                        auto.assign = FALSE)
    
    stock_list[[symbol]] <- stock
  }
  
  return(stock_list)
}

# Load stocks from portfolio.txt
stocks <- load_stock_data("C:/Users/Hp/Documents/BDA 400/Oluseun_Banire_BDA400_A02/data/portfolio.txt")

# Display loaded data
print(stocks)

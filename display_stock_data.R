library(quantmod)

display_stock_data <- function(stock_list){
  
  for(symbol in names(stock_list)){
    
    cat("\n=====================================\n")
    cat("Stock:", symbol, "\n")
    cat("=====================================\n")
    
    print(head(stock_list[[symbol]]))
    
    cat("\nLast 6 Records\n")
    print(tail(stock_list[[symbol]]))
    
    cat("\nStructure\n")
    print(str(stock_list[[symbol]]))
    
    cat("\nSummary\n")
    print(summary(stock_list[[symbol]]))
    
  }
  
}

display_stock_data(stocks)

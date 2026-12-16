library(quantmod)

# Function to plot stock charts
plot_stock_data <- function(stock_list) {
  
  for(symbol in names(stock_list)) {
    
    stock <- stock_list[[symbol]]
    
    chartSeries(
      stock,
      name = paste(symbol, "Stock Price"),
      theme = chartTheme("white"),
      TA = NULL
    )
    
  }
  
}

# Plot all stocks
plot_stock_data(stocks)
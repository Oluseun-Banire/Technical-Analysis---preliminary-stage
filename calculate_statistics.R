library(TTR)

calculate_statistics <- function(stock_list) {
  statistics <- data.frame()
  for(symbol in names(stock_list)) {
    stock <- stock_list[[symbol]]
    
    close_price <- Cl(stock)
    mean_price <- mean(close_price)
    median_price <- median(close_price)
    sd_price <- sd(close_price)
    moving_average <- tail(SMA(close_price, n = 20), 1)
    mode_price <- as.numeric(
      names(
        sort(
          table(round(close_price, 2)),
          decreasing = TRUE
        )[1]
      )
    )
    statistics <- rbind(
      statistics,
      data.frame(
        Stock = symbol,
        Mean = round(mean_price, 2),
        Median = round(median_price, 2),
        Mode = round(mode_price, 2),
        StdDev = round(sd_price, 2),
        MovingAverage20 = round(as.numeric(moving_average), 2)
      )
    )
  }
  
  return(statistics)
  
}

stock_statistics <- calculate_statistics(stocks)

print(stock_statistics)

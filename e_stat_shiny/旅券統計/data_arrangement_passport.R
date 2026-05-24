setwd("./旅券統計")
library(tidyverse)
library(readxl)

files <- dir()
files <- files[str_detect(files, ".xls")]

years_ <- 2018:2024

result <- NULL

for(i in 1:length(files)){
  if(i < 6){
    d <- read_excel(files[i], sheet = 7)
    
    v <- 
      d[1, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove("年代") |> 
      str_trim()
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-2, -50:-52), ] |> 
      pivot_longer(2:10)
    
    d$year <- years_[i]
    
    colnames(d) <- c("pref", "type", "value", "year")
    
    result <- rbind(result, d)
  } else {
    d <- read_excel(files[i], sheet = 5)
    
    v <- 
      d[1, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove("年代") |> 
      str_trim()
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-2, -50:-52), ] |> 
      pivot_longer(2:10)
    
    d$year <- years_[i]
    
    colnames(d) <- c("pref", "type", "value", "year")
    
    result <- rbind(result, d)
  }
  
}

result$pref <- case_when(
  result$pref == "北海道" ~ "北海道",
  result$pref == "東京" ~ "東京都",
  result$pref == "大阪" ~ "大阪府",
  result$pref == "京都" ~ "京都府",
  .default = paste0(result$pref, "県"))

write_csv(result, "passport.csv")


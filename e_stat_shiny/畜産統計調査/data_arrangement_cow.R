setwd("./畜産統計調査")
library(tidyverse)
library(readxl)

files <- dir()
files <- files[str_detect(files, ".xls")]

files_001 <- files[str_detect(files, "-001")]

result_001 <- NULL

year <- 2018:2025

for(i in 1:length(files_001)){
  
  if(i %in% c(1, 2, 4, 5)){
    
    d <- read_excel(files_001[i])
    
    v1 <- d[7, ] |> unlist() |> unname()
    v2 <- d[8, ] |> unlist() |> unname() 
    v3 <- d[9, ] |> unlist() |> unname() 
    v4 <- d[11, ] |> unlist() |> unname() 
    
    v <- if_else(is.na(v1), v2, v1)
    v <- if_else(is.na(v), v3, v)
    v <- if_else(is.na(v), v4, v)
    v[17] <- "子畜 (２歳未満の未経産牛)"
    v[23] <- "対前年比 飼育戸数"
    v[24] <- "対前年比 飼育頭数"
    v <- str_remove_all(v, "\n") |> str_remove_all(" ")
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-27, -75:-79), c(2, 10:24)] |> 
      pivot_longer(2:16) |> 
      mutate(value = as.numeric(value))
    
    colnames(d) <- c("pref", "type", "value")
    d <- cbind(d, year = year[i])
    
    result_001 <- rbind(result_001, d)
    
  } else if (i == 3) {
    d <- read_excel(files_001[i])
    
    v1 <- d[7, ] |> unlist() |> unname()
    v2 <- d[8, ] |> unlist() |> unname() 
    v3 <- d[9, ] |> unlist() |> unname() 
    v4 <- d[11, ] |> unlist() |> unname() 
    
    v <- if_else(is.na(v1), v2, v1)
    v <- if_else(is.na(v), v3, v)
    v <- if_else(is.na(v), v4, v)
    v[17] <- "子畜 (２歳未満の未経産牛)"
    v <- str_remove_all(v, "\n") |> str_remove_all(" ")
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-27, -75:-79), c(2, 10:22)] |> 
      pivot_longer(2:14) |> 
      mutate(value = as.numeric(value))
    
    colnames(d) <- c("pref", "type", "value")
    d <- cbind(d, year = year[i])
    
    result_001 <- rbind(result_001, d)
    
  } else if (i == 6) {
    d <- read_excel(files_001[i])
    
    v1 <- d[7, ] |> unlist() |> unname()
    v2 <- d[8, ] |> unlist() |> unname() 
    v3 <- d[9, ] |> unlist() |> unname() 
    v4 <- d[11, ] |> unlist() |> unname() 
    
    v <- if_else(is.na(v1), v2, v1)
    v <- if_else(is.na(v), v3, v)
    v <- if_else(is.na(v), v4, v)
    v <- str_remove_all(v, "\n") |> str_remove_all(" ")
    v[19] <- "対前年比飼育戸数"
    v[20] <- "対前年比飼育頭数"
    
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-27, -75:-79), c(2, 10:20)] |> 
      pivot_longer(2:12) |> 
      mutate(value = as.numeric(value))
    
    colnames(d) <- c("pref", "type", "value")
    d <- cbind(d, year = year[i])
    
    result_001 <- rbind(result_001, d)
    
  } else {
    d <- read_excel(files_001[i])
    
    v1 <- d[5, ] |> unlist() |> unname()
    v2 <- d[6, ] |> unlist() |> unname() 
    v3 <- d[7, ] |> unlist() |> unname() 
    v4 <- d[8, ] |> unlist() |> unname() 
    
    v <- if_else(is.na(v1), v2, v1)
    v <- if_else(is.na(v), v3, v)
    v <- if_else(is.na(v), v4, v)
    v[17] <- "対前年比飼育戸数"
    v[18] <- "対前年比飼育頭数"
    v <- str_remove_all(v, "\n") |> str_remove_all(" ") |> str_remove_all("\r")
    
    colnames(d) <- v
    d <- 
      d |> 
      _[c(-1:-24, -72:-76), c(1, 4:18)] |> 
      pivot_longer(2:16) |> 
      mutate(value = as.numeric(value))
    
    colnames(d) <- c("pref", "type", "value")
    d <- cbind(d, year = year[i])
    
    result_001 <- rbind(result_001, d)
  }

}


result_001$pref <- case_when(
  result_001$pref == "北海道" ~ "北海道",
  result_001$pref == "東京" ~ "東京都",
  result_001$pref == "大阪" ~ "大阪府",
  result_001$pref == "京都" ~ "京都府",
  .default = paste0(result_001$pref, "県"))

write_csv(result_001, "cow_output.csv")

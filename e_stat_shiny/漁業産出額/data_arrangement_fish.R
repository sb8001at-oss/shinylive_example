setwd("./漁業産出額")
library(tidyverse)
library(readxl)

files <- dir()
files <- files[str_detect(files, ".xls")]
years_ <- c(2020:2024, 2016:2019)

result <- NULL

for(i in 1:length(files)){
  
  print(i)
  
  if(i < 6){
    d <- read_excel(files[i], skip = 3)
    v <- 
      colnames(d) |> 
      str_remove_all("...[0-9][0-9]") |> 
      str_remove_all("...[0-9]") |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　") |> 
      str_remove_all("ア＋イ") |> 
      str_remove_all("ア")
    
    v1 <- 
      d[1, ] |> 
        unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v2 <- 
      d[2, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v_c <- if_else(is.na(v1), v2, v1)
    v_c <- if_else(str_length(v) == 0, v_c, v)
    
    if(i >= 3){
      d <- d[-1:-4, ]
      d <- d[-40:-66, ]
    } else {
      d <- d[-1:-5, ]
      d <- d[-40:-66, ]      
    }

    colnames(d) <- v_c
    
    d_uminashi <- 
      c("栃木", "群馬", "埼玉", "山梨", "長野", "岐阜", "滋賀", "奈良") |> 
      cbind(matrix(0, nrow = 8, ncol = 90)) |> 
      as.data.frame()
    
    colnames(d_uminashi) <- v_c
    
    temp <- d |> 
      rbind(d, d_uminashi) |> 
      _[, -2:-3] |> 
      pivot_longer(2:89) |> 
      rename(pref = "都道府県・大海区", type = "name", value = "value") |> 
      mutate(value = if_else(str_detect(value, "-"), "0", value)) |> 
      mutate(value = if_else(str_detect(value, "x"), "0", value) |> as.numeric()) |> 
      mutate(year = years_[i])
    
    result <- rbind(result, temp)
    
  } else if(i == 9){
    d <- read_excel(files[i], skip = 3)
    
    v <- 
      colnames(d) |> 
      str_remove_all("...[0-9][0-9]") |> 
      str_remove_all("...[0-9]") |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　") |> 
      str_remove_all("ア＋イ") |> 
      str_remove_all("ア")
    
    v1 <- 
      d[1, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v2 <- 
      d[2, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v_c <- if_else(is.na(v1), v2, v1)
    v_c <- if_else(str_length(v) == 0, v_c, v) |> str_remove_all("\n")
    
    d <- d[-1:-5, ]
    d <- d[-40:-66, ]
    colnames(d) <- v_c
    
    d_uminashi <- 
      c("栃木", "群馬", "埼玉", "山梨", "長野", "岐阜", "滋賀", "奈良") |> 
      cbind(matrix(0, nrow = 8, ncol = 90)) |> 
      as.data.frame()
    
    colnames(d_uminashi) <- v_c
    
    temp <- d |> 
      rbind(d, d_uminashi) |> 
      _[, -2:-3] |> 
      pivot_longer(2:89) |> 
      rename(pref = "都道府県・大海区", type = "name", value = "value") |> 
      mutate(value = if_else(str_detect(value, "-"), "0", value)) |> 
      mutate(value = if_else(str_detect(value, "x"), "0", value) |> as.numeric()) |> 
      mutate(year = years_[i])
    
    result <- rbind(result, temp)
    
  } else {
    d <- read_excel(files[i], skip = 3)
    
    v <- 
      colnames(d) |> 
      str_remove_all("...[0-9][0-9]") |> 
      str_remove_all("...[0-9]") |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　") |> 
      str_remove_all("ア＋イ") |> 
      str_remove_all("ア")
    
    v1 <- 
      d[1, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v2 <- 
      d[2, ] |> 
      unlist() |> 
      unname() |> 
      str_remove_all("\r\n") |> 
      str_remove_all(" ") |> 
      str_remove_all("　　　") |> 
      str_remove_all("　　") |> 
      str_remove_all("　")
    
    v_c <- if_else(is.na(v1), v2, v1)
    v_c <- if_else(str_length(v) == 0, v_c, v) |> str_remove_all("\n")
    
    d <- d[-1:-5, ]
    d <- d[-40:-66, ]
    
    if(i == 6){d <- d[-40, ]}
    
    colnames(d) <- v_c
    
    d_uminashi <- 
      c("栃木", "群馬", "埼玉", "山梨", "長野", "岐阜", "滋賀", "奈良") |> 
      cbind(matrix(0, nrow = 8, ncol = 87)) |> 
      as.data.frame()
    
    colnames(d_uminashi) <- v_c
    
    temp <- d |> 
      rbind(d, d_uminashi) |> 
      _[, -2:-3] |> 
      pivot_longer(2:86) |> 
      rename(pref = "都道府県・大海区", type = "name", value = "value") |> 
      mutate(value = if_else(str_detect(value, "-"), "0", value)) |> 
      mutate(value = if_else(str_detect(value, "x"), "0", value) |> as.numeric()) |> 
      mutate(year = years_[i])
    
    result <- rbind(result, temp)
  }
}  

result$pref <- case_when(
  result$pref == "北海道" ~ "北海道",
  result$pref == "東京" ~ "東京都",
  result$pref == "大阪" ~ "大阪府",
  result$pref == "京都" ~ "京都府",
  .default = paste0(result$pref, "県"))

write_csv(result, "fish_prod.csv")

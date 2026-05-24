setwd("./林業産出額")
library(tidyverse)
library(readxl)

files <- dir()
files <- files[str_detect(files, ".xls")]

result <- NULL

for(i in 1:length(files)){
  d <- read_excel(files[i])
  pref <- d[3, 1] |> unlist()
  
  v1 <- d[4, ] |> unlist() |> unname()
  v2 <- d[5, ] |> unlist() |> unname()
  v3 <- d[6, ] |> unlist() |> unname()
  v4 <- d[7, ] |> unlist() |> unname()
  
  v <- if_else(is.na(v1), v2, v1)
  v <- if_else(is.na(v), v3, v) 
  v <- if_else(is.na(v), v4, v) 
  
  d <- d[9:47, ]
  
  year <- d[, 1] |> unlist() |> str_sub(start = -5, end = -2) |> as.numeric() |> unname()
  
  d[, 1] <- year
  colnames(d) <- v
  d <- 
    d |> 
    _[, -23] |> 
    mutate(pref = pref) |> 
    pivot_longer(2:22) |> 
    rename(year = "年次", pref = pref, type = name, value = value) |> 
    mutate(value = if_else(str_detect(value, "-"), "0", value)) |> 
    mutate(value = if_else(str_detect(value, "x"), "0", value)) |> 
    mutate(value = if_else(str_detect(value, "…"), "0", value) |> as.numeric())
  
  result <- rbind(result, d)
}

result$pref <- case_when(
  result$pref == "北海道" ~ "北海道",
  result$pref == "東京" ~ "東京都",
  result$pref == "大阪" ~ "大阪府",
  result$pref == "京都" ~ "京都府",
  .default = paste0(result$pref, "県"))

write_csv(result, "forestry_output.csv")

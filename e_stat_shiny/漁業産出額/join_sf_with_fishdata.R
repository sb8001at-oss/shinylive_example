library(tidyverse)
library(sf)
library(ragg)

setwd("./漁業産出額")

pf <- st_read("../geojson/jp_pref_small.geojson")

# 利用するときに列の名前を変えた方がよい
colnames(pf) <- c("pref", "geometry")

d <- read_csv("fish_prod.csv")

d$pref <- case_when(
  d$pref == "北海道" ~ "北海道",
  d$pref == "東京" ~ "東京都",
  d$pref == "大阪" ~ "大阪府",
  d$pref == "京都" ~ "京都府",
  .default = paste0(d$pref, "県"))

dpf <- left_join(pf, d |> distinct(), by = join_by(pref))

dpf |> filter(type == "ふぐ類", year == 2020) |> select(value, geometry) |> plot()

# とても重いので、joinしたものを保存して読み込むより、データを個々に読み込んでleft_joinで結合した方がよい
#st_write(dpf, "fish_prod.geojson", layer_options = "ENCODING=UTF-8", append = FALSE)
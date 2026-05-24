library(tidyverse)
library(sf)
# library(ragg) sfが大きいとplotでの表示が遅くなるので、raggをロードしてもよい

setwd("./geojson")

# 国土数値情報ダウンロードサイトから行政区域データ->全国をダウンロードし、
# perfectureのデータをロードする。サイズが大きくそのままでは取り扱いにくい。
# https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-N03-2026.html
pref_sf <- st_read("N03-20260101_prefecture.geojson")

# 上記のgeojsonではgeometryが市町村で分かれているので、group_byとst_unionで
# 各都道府県を一つのgeometryとなるようにまとめる
# st_simplifyしてからst_unionを実行しないと非常に時間がかかる
pref_sf_s <- 
  pref_sf |> 
  st_simplify(preserveTopology = TRUE, dTolerance = 1000) |> # 1km単位に簡略化
  group_by(N03_001) |> 
  summarise(geometry = st_union(geometry))

# 島嶼部を含むので、用途によっては市町村名を含むデータで取り除いてもよいかもしれない

# dTolerance = 1000だと500kb弱になる
object.size(pref_sf_s)

# warningが出るが特に問題は起こらない
st_write(pref_sf_s, "jp_pref_small.geojson", layer_options = "ENCODING=UTF-8", append = FALSE)
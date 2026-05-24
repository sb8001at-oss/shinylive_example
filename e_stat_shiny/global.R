if(!require(shiny)) install.packages("shiny")
if(!require(tidyverse)) install.packages("tidyverse")
if(!require(sf)) install.packages("sf")
if(!require(bslib)) install.packages("bslib")
if(!require(showtext)) install.packages("showtext")

font.paths("./")
font.add("noto", "NotoSansJP-VariableFont_wght.ttf")
showtext_auto()

tag <- c("漁業産出額", "畜産統計調査", "旅券統計", "林業産出額")
pref <- c("北海道", "青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県", "茨城県", "栃木県", "群馬県",
          "埼玉県", "千葉県", "東京都", "神奈川県", "新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県",
          "岐阜県", "静岡県", "愛知県", "三重県", "滋賀県", "京都府", "大阪府", "兵庫県", "奈良県", "和歌山県",
          "鳥取県", "島根県", "岡山県", "広島県", "山口県", "徳島県", "香川県", "愛媛県", "高知県", "福岡県",
          "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県", "沖縄県")
filename <- c("fish_prod.csv", "cow_output.csv", "passport.csv", "forestry_output.csv")
pf<- read_sf("./geojson/jp_pref_small.geojson")
colnames(pf) <- c("pref", "geometry")

load_data <- function(tag_index){
  d <- paste0("./", tag[tag_index], "/", filename[tag_index]) |> read_csv()
  dpf <- left_join(pf, d |> distinct(), by = join_by(pref))
  
  info_data <- 
    paste0("./", tag[tag_index], "/", tag[tag_index], ".txt") |> 
    scan(sep = "\n", what = "character") |> 
    str_replace_all("\t", " ")
  
  data_input <-
    list(
      data_sf = dpf,
      year = unique(d$year |> unlist()) |> sort() |> as.integer(),
      type = unique(d$type |> unlist()),
      info = info_data
    )
  
  data_input
}

pacman::p_load("shinylive")

# shinyliveのassetsをダウンロードする（パッケージのファイルとしてローカルディレクトリに保存される）
assets_download()

# assetsが無い場合、assetsのダウンロードが始まる
# assetsがある場合、shinyをshinylive用に変換する
# 使用するパッケージのインストールも行われる（webR用のライブラリとしてダウンロードされる）
# ローカルのパッケージのバージョンとwebRのバージョンが異なるとWarningが出る
shinylive::export("e_stat_shiny", "site")

httpuv::runStaticServer("site/")

# assetsを保存した場所などの情報を得る
# fontsはassetsのshinylive/pyodide/fontsに保存されている
# こちらのfontsに加えないとshowtextから読み込めないのかどうかはよくわからない
assets_info()

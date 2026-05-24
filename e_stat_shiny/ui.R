page_sidebar(
    theme = bs_theme(bootswatch = "minty"),
    title = "Shiny Dashboardsの例：e-statデータの表示",
    sidebar = sidebar(
        title = "データの選択",
        
        selectInput(
        "data_source", "データの種類",
        tag
        ),
        
        selectInput(
            "pref", "都道府県",
            choices = pref
        ),
        
        selectInput(
            "type", "調査項目",
            choices = NULL
        ),
        
        selectInput(
            "year", "調査年度",
            choices = NULL
        ),
        
        textOutput("info")
 
    ),
    layout_columns(
        card(
            plotOutput("map_pref")
        ),
        
        card(
            plotOutput("hist_type")
        )
    ),

    
    layout_columns(
        card(
            plotOutput("hist_pref")
        ),
        
        card(
            tableOutput("dsf_table"), height = "400px"
        ) 
    )
)

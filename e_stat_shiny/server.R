function(input, output, session) {
    
    r_data <- reactive(load_data(which(tag == input$data_source)))

    observeEvent(
        input$data_source,
        {
            updateSelectInput(session, "year", choices = r_data()$year)
            updateSelectInput(session, "type", choices = r_data()$type)
        })
    
    output$map_pref <-
        renderPlot({
            r_data()$data_sf |>
                filter(type == input$type, year == input$year) |>  
                _["value"] |> 
                plot(main = input$type)
        })
            
    output$hist_type <-
        renderPlot(
            r_data()$data_sf |> 
                st_drop_geometry() |> 
                filter(pref == input$pref, year == input$year) |> 
                filter(!str_detect(type, "計")) |> 
                filter(!str_detect(type, "海面漁業")) |> 
                filter(!str_detect(type, "魚類")) |> 
                filter(!str_detect(type, "貝類")) |> 
                filter(!str_detect(type, "海藻類")) |> 
                filter(!str_detect(type, "飼養頭数")) |> 
                filter(!str_detect(type, "飼養戸数")) |> 
                filter(!str_detect(type, "割合")) |> 
                filter(!str_detect(type, "対前年比")) |> 
                filter(!str_detect(type, "林業産出額")) |> 
                filter(!str_detect(type, "広葉樹")) |> 
                filter(!str_detect(type, "針葉樹")) |> 
                filter(!str_detect(type, "栽培きのこ類")) |> 
                filter(value > 0) |>
                arrange(desc(value)) |> 
                na.omit() |> 
                ggplot(aes(x = reorder(type, value, decreasing = TRUE), y = value, color = value, fill = value)) +
                geom_bar(stat = "identity") +
                theme(legend.position = "none", axis.text.x = element_text(size=10, angle = 90, hjust = 1)) +
                labs(
                    title = paste0(input$data_source, ": ", input$pref, "(", input$year, "年）"),
                    x = "調査項目",
                    y = input$data_source)
        )
        
    
    output$hist_pref <-
        renderPlot(
            r_data()$data_sf |> 
                st_drop_geometry() |> 
                filter(type == input$type, year == input$year) |> 
                filter(value > 0) |> 
                arrange(desc(value)) |> 
                _[1:10, ] |> 
                na.omit() |> 
                ggplot(aes(x = reorder(pref, value, decreasing = TRUE), y = value, color = value, fill = value)) +
                geom_bar(stat = "identity") +
                theme(legend.position = "none", axis.text.x = element_text(size=10, angle = 90, hjust = 1)) +
                labs(
                    title = paste0(input$data_source, ": ", input$type, "(", input$year, "年）"),
                    x = "都道府県（トップ10）",
                    y = input$type)
        )
    
    output$dsf_table <- 
        renderTable(
            r_data()$data_sf |> 
                st_drop_geometry() |> 
                filter(type == input$type, year == input$year) |> 
                filter(value > 0) |> 
                arrange(desc(value))
        )
    
    output$info <-
        renderText(
            r_data()$info[11]
        )

}

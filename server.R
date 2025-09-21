#library(shiny)

shinyServer(function(input, output, session) {
  autoInvalidate <- reactiveTimer(3600000, session)

  output$Olwen <- renderImage({
     if (input$OnOff) {
       MainCalculateRepos(input$Report, input$DateStart, input$DateEnd, input$Curswapname, input$Curspotname, input$Atime, input$NextDate)
#	   autoInvalidate()
	 }
    list(src = "C:\\Olwen\\olwen.jpg", width = 400, height = 800)
  }, deleteFile = FALSE)
  
  output$Result <- renderTable({
     if (input$OnOff) {
       MainCalculateRepos(input$Report, input$DateStart, input$DateEnd, input$Curswapname, input$Curspotname, input$Atime, input$NextDate)
	 }
  })
  
})
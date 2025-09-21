#library(shiny)

shinyUI(fluidPage(

  titlePanel("Olwen"),

  sidebarLayout(

    sidebarPanel(
	  h4("Data is taken from"),
	  p("\\\\192.168.1.204\\share\\People\\<Name-of-the-author>\\Data\\"),
	  strong("Column swappl will be added to optimiserResult.csv, and result will be shown in Result panel"),
	  hr(),
	  checkboxInput("OnOff", label = "On", value = FALSE),
	  dateInput("DateStart", label = "First backtest day"),
      dateInput("DateEnd", label = "Last backtest day"),
      dateInput("NextDate", label = "First trading day after end of backtest"),
	  textInput("Report", label = "Path to backtest report"),
	  textInput("Atime", label = "swap/repo time", value = "10:20:00"),
	  textInput("Curswapname",  label = "swap/repo ticker", value = "USD000TODTOM@CETS"),
	  textInput("Curspotname", label = "spot ticker", value = "USD000UTSTOM@CETS")
    ),
    mainPanel(
	 tabsetPanel(
	   tabPanel("Olwen",
	    imageOutput("Olwen")
	   ),
	  tabPanel("Result",
   	    tableOutput("Result")
	  )
	 )
	)
  )
))
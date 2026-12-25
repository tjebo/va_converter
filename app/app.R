library(shiny)
library(rclipboard)
library(purrr)
library(eye)
library(markdown) # needed by includeMarkdown(); listed so shinylive bundles it
quiet_va <- purrr::quietly(va)
quiet_va_mixed <- purrr::quietly(va_mixed)

ui <- navbarPage("Visual acuity converter",
  selected = "Converter",
  collapsible = TRUE,
  tags$head(tags$style("
                       nav .container {
                           margin-left:10px; width: 100%;
                       }")),
  tags$script(src = "enter_button.js"),
  tags$script(src = "links.js"),
  # useShinyjs(),

  tabPanel(
    "Converter",
    textAreaInput("VAval", "VA values, copied from excel column or comma separated*", 
              placeholder = "To convert, click \"Conversion\" or hit Enter"),
    checkboxInput("mixed", 
                  "Mixed notation", 
                  value = FALSE, width = NULL), 
    conditionalPanel(
      condition = "input.mixed == true",
      p("Select which notation is allowed and the order of precedence
        (cf tab 'mixed entries')"),
      splitLayout(cellArgs = list(style = "padding: 10px"),
                  tags$head(tags$style(HTML(".shiny-split-layout > div {overflow: visible;}"))),
                  cellWidths = c("0%","10%", "10%", "10%", "10%", "10%"),
                  selectInput(
                    "not1", "Notation 1",
                    choices = c(
                      "Snellen" = "snellen",
                      "ETDRS" = "etdrs",
                      "logMAR" = "logmar",
                      "Snellen dec" = "snellendec"
                    )
                  ),
                  selectInput(
                    "not2", "Notation 2",
                    choices = c(
                      "ETDRS" = "etdrs",
                      "logMAR" = "logmar",
                      "Snellen dec" = "snellendec",
                      "Snellen" = "snellen",
                      "None" = "null"
                    )
                  ),
                  selectInput(
                    "not3", "Notation 3",
                    choices = c(
                      "logMAR" = "logmar",
                      "Snellen dec" = "snellendec",
                      "Snellen" = "snellen",
                      "ETDRS" = "etdrs",
                      "None" = "null"
                    )
                  ),
                  selectInput(
                    "not4", "Notation 4",
                    choices = c(
                      "Snellen dec" = "snellendec",
                      "Snellen" = "snellen",
                      "ETDRS" = "etdrs",
                      "logMAR" = "logmar",
                      "None" = "null"
                    )
                  )
      )
    ),
    p(""),
    selectInput(
      "to", "To:",
      c(
        "logMAR" = "logmar",
        "ETDRS" = "etdrs",
        "Snellen" = "snellen"
      )
    ),
    conditionalPanel(
      condition = "input.to == \"snellen\"",
      selectInput(
        "type", "To which Snellen type:",
        c(
          "feet" = "ft",
          "meter" = "m",
          "decimal" = "dec"
        )
      )
    ),
    tags$details(tags$summary("More options"),
    # actionButton(inputId = "button", label = "Advanced options", value = 0),
    br(),
    # box(
    #   id = "myBox", 
      
      selectInput(
        "smallstep", "Use Snellen +/- entries",
        c(
          "as Snellen steps" = "false", 
          "as logMAR value" = "true")
      ),
      selectInput(
        "from", "Pick notation",
        c("Automatic" = "null",
          "logMAR" = "logmar",
          "ETDRS" = "etdrs",
          "Snellen" = "snellen",
          "Snellen decimal" = "snellendec"
        )
      ),
    ),
    br(), 
    actionButton("runVA", "Conversion", class = "btn-success"),
    br(), br(),
    htmlOutput("to_VA"),
    br(),
    rclipboardSetup(),
    uiOutput("clip1"), 
    uiOutput("clip2"), 
    br(),
    verbatimTextOutput("to_message"),
    br(),
    p("*logMAR, ETDRS, Snellen (feet/meter/decimal), and \"qualitative\" accepted.
        "),
    p("Qualitative: either of NLP, NPL, LP, PL, CF or HM"),
    p("Snellen: format xx/yy required, +/- allowed"),
    p("Example 1 (Snellen feet): 20/40, 20/40-2, 20/50+2, HM"),
    p("Example 2 (logMAR): 0.6, 0.8, -0.3"),
    p("Example 3 (ETDRS): 85, 78, 65, 23"),
    p("Example 4 (Snellen decimal - pick 'snellendec' in more options): 0.1, 1.0, 0.5"),
  ),
  tabPanel(
    "Conversion",
    includeMarkdown("conversion.md")
  ),
  tabPanel(
    "Detection",
    includeMarkdown("detection.md")
  ),
  tabPanel(
    "Mixed entries",
    includeMarkdown("mixed.md")
  ),
  tabPanel(
    "Cleaning",
    includeMarkdown("cleaning.md")
  ),
  tabPanel(
    "Conversion chart",
    includeMarkdown("chart.md")
  ),
  tabPanel(
    "About",
    includeMarkdown("about.md")
  )
)

server <- function(input, output, session) {
  
  
  
    quiet_list <- reactive({
        req(input$runVA)
        # split on commas, line breaks and tabs (Excel rows/columns);
        # drop blanks so trailing line breaks don't become NA
        converting <- trimws(unlist(strsplit(isolate(input$VAval), "[,\r\n\t]+")))
        converting <- converting[converting != ""]
        req(length(converting) > 0)
        smallstep <- input$smallstep == "true"
        from <- input$from
        mixed <- input$mixed 
        possible <- c(input$not1, input$not2, input$not3, input$not4)
        possible <- possible[possible != "none"]
        
        if(from == "null"){
          from <- NULL
        }
        if(mixed){
          quiet_list <- quiet_va_mixed(x = converting,
                                       to = input$to,
                                       possible = possible)
          
        } else {
          quiet_list <- quiet_va(x = converting,
                                 to = input$to,
                                 type = input$type,
                                 smallstep = smallstep,
                                 from = from
          )
        }
         quiet_list
        }
    )

 output$to_VA <- renderText({
     paste("<b>", paste(quiet_list()$result , collapse = ", "), "</b>")
 })

 output$clip1 <- renderUI({
     rclipButton("clipbtn1", "Copy to clipboard (as csv)",
                 paste(quiet_list()$result , collapse = ", "), icon = icon("clipboard"))
 })
 output$clip2 <- renderUI({
     rclipButton("clipbtn2", "Copy to clipboard (as column)",
                 paste(quiet_list()$result , collapse = "\n"), icon = icon("clipboard"))
 })

 output$to_message <- renderText({
     quiet_list()$messages
 })
    
}

# Run the application 
shinyApp(ui = ui, server = server)

# SPDX-License-Identifier: GPL-3.0-or-later
library(shiny)
source("R/engine.R",local=TRUE)
source("R/corpus.R",local=TRUE)
source("R/project.R",local=TRUE)
source("R/retrieval.R",local=TRUE)
options(shiny.maxRequestSize=20*1024^2)
ui <- navbarPage("PolarQUAL 0.2 experimental",
  header=tags$div(style="padding:12px;background:#eef5f5",
    "Version experimental: resultados pendientes de validacion frente a HOISAN/GSEQ. GPL-3.0; sin garantia."),
  tabPanel("Corpus",sidebarLayout(sidebarPanel(
    fileInput("files","Entrevistas TXT",multiple=TRUE,accept=".txt"),
    textInput("seq","Identificador","E01"),
    textAreaInput("raw","Texto: una unidad por linea",rows=8),
    actionButton("add","Agregar entrevista"),
    actionButton("demo","Cargar ejemplo sintetico"),
    fileInput("csv","Importar matriz CSV codificada",accept=".csv"),
    textAreaInput("book","Codigo | definicion",value="ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma",rows=6),
    actionButton("apply_book","Aplicar categorias"),
    downloadButton("save","Guardar matriz CSV"),
    downloadButton("project_save","Guardar proyecto SQLite"),
    fileInput("project_load","Abrir proyecto SQLite (reemplaza el corpus actual)",accept=c(".polarqual",".sqlite")),
    helpText("El proyecto contiene texto y códigos sin cifrar. Guárdelo en un lugar privado.")
  ),mainPanel(h3("Corpus y libro de codigos"),tableOutput("book_view"),tableOutput("preview")))),
  tabPanel("Codificacion",sidebarLayout(sidebarPanel(
    selectInput("sequence","Entrevista",choices=NULL),
    selectInput("unit","Unidad",choices=NULL),
    checkboxGroupInput("present","Categorias presentes",choices=NULL),
    actionButton("mark","Confirmar codificacion completa"),
    actionButton("unknown","Marcar unidad sin revisar"),
    helpText("Confirmar asigna 1 a las seleccionadas y 0 a las demas. Sin revisar = NA.")
  ),mainPanel(h3("Unidad de significado"),verbatimTextOutput("fragment"),tableOutput("coded")))),
  tabPanel("Analisis",sidebarLayout(sidebarPanel(
    numericInput("m","Retardos por direccion",5,min=1,max=20,step=1),
    numericInput("threshold","Umbral vectorial convencional",1.96,min=0,step=.01),
    checkboxInput("ack","Acepto que el motor es experimental y he revisado la matriz",FALSE),
    actionButton("run","Calcular"),
    selectInput("focal","Categoria focal",choices=NULL),
    selectInput("field","Matriz",choices=c("prospective","retrospective","radius","angle","quadrant","above_threshold")),
    downloadButton("export","Exportar resultados ZIP")
  ),mainPanel(h3("Resultados"),textOutput("status"),plotOutput("polar",height="500px"),
    h4("Vectores"),tableOutput("vectors"),h4("Matriz"),tableOutput("matrix"),
    h4("Retardos"),tableOutput("lags"),
    h4("Recuperar fragmentos"),selectInput("target","Categoría condicionada",choices=NULL),
    numericInput("trace_lag","Retardo",1,min=-20,max=20,step=1),
    tableOutput("trace"), downloadButton("trace_save","Exportar fragmentos CSV")))),
  tabPanel("Acuerdo",sidebarLayout(sidebarPanel(
    fileInput("a","Matriz codificador A"),
    fileInput("b","Matriz codificador B"),
    actionButton("agreement","Calcular kappa por codigo")
  ),mainPanel(helpText("CSV con sequence, unit y categorias binarias. Se exige coincidencia exacta de unidades."),tableOutput("agreement_table"))))
)
server <- function(input,output,session) {
  rv <- reactiveValues(d=NULL,book=NULL,result=NULL,agreement=NULL)
  safe <- function(expr) tryCatch(force(expr),error=function(e) showNotification(conditionMessage(e),type="error",duration=8))
  codes <- reactive({ req(rv$book); rv$book$code })
  invalidate_result <- function() { rv$result <- NULL; rv$agreement <- NULL; updateCheckboxInput(session,"ack",value=FALSE) }
  observeEvent(input$apply_book,safe({
    b <- parse_codebook(input$book)
    if(!is.null(rv$d)) {
      old <- if(is.null(rv$book)) character() else rv$book$code
      removed <- setdiff(old,b$code)
      if(length(removed)) stop("No se permite eliminar categorias existentes en esta version. Exporte primero.")
      rv$d <- add_codes(rv$d,b$code)
    }
    rv$book <- b; invalidate_result()
  }))
  append_docs <- function(d) {
    if(is.null(rv$book)) rv$book <- parse_codebook(input$book)
    d <- add_codes(d,rv$book$code)
    if(!is.null(rv$d)) {
      if(any(d$sequence %in% rv$d$sequence)) stop("Identificador de entrevista duplicado")
      d <- rbind(rv$d,d)
    }
    rv$d <- validate_events(d,rv$book$code); invalidate_result()
  }
  observeEvent(input$add,safe({ append_docs(segment_lines(input$raw,input$seq)) }))
  observeEvent(input$files,safe({
    f <- input$files
    d <- do.call(rbind,lapply(seq_len(nrow(f)),function(i) {
      segment_lines(readLines(f$datapath[i],encoding="UTF-8",warn=FALSE),tools::file_path_sans_ext(f$name[i]))
    }))
    append_docs(d)
  }))
  observeEvent(input$csv,safe({
    d <- read.csv(input$csv$datapath,check.names=FALSE,colClasses=c(sequence="character"),na.strings=c("","NA"))
    b <- parse_codebook(input$book)
    if(!"text" %in% names(d)) d$text <- rep("",nrow(d))
    d$text <- as.character(d$text); d$text[is.na(d$text)] <- ""
    d <- validate_events(d[c("sequence","unit","text",b$code)],b$code)
    rv$book <- b; rv$d <- d; invalidate_result()
  }))
  observeEvent(input$demo,{
    b <- parse_codebook("ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma")
    # Deterministic synthetic data, not participant data.
    d <- do.call(rbind,lapply(1:4,function(i) {
      u <- 1:60
      data.frame(sequence=paste0("SIM",i),unit=u,text=paste("Unidad sintetica",u),
        ANS=as.integer((u+i)%%7<3),APO=as.integer((u+i+1)%%7<3),CAL=as.integer((u+i)%%5<2))
    }))
    rv$book <- b; rv$d <- d
    updateTextAreaInput(session,"book",value="ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma")
    invalidate_result()
  })
  observe({
    req(rv$d)
    choices <- unique(rv$d$sequence)
    sel <- isolate(input$sequence)
    updateSelectInput(session,"sequence",choices=choices,selected=if(length(sel)&&sel %in% choices) sel else choices[1])
  })
  observe({
    req(rv$d,input$sequence)
    choices <- rv$d$unit[rv$d$sequence==input$sequence]
    sel <- isolate(input$unit)
    updateSelectInput(session,"unit",choices=choices,selected=if(length(sel)&&sel %in% choices) sel else choices[1])
  })
  current <- reactive({
    req(rv$d,input$sequence,input$unit)
    i <- which(rv$d$sequence==input$sequence & rv$d$unit==as.numeric(input$unit))
    req(length(i)==1); i
  })
  observe({
    req(rv$d,rv$book)
    i <- current()
    z <- unlist(rv$d[i,codes(),drop=FALSE])
    updateCheckboxGroupInput(session,"present",choices=codes(),selected=names(z)[which(z==1)])
  })
  observeEvent(input$mark,safe({
    i <- current(); d <- rv$d
    for(c in codes()) d[[c]][i] <- as.integer(c %in% input$present)
    rv$d <- d; invalidate_result()
  }))
  observeEvent(input$unknown,safe({
    i <- current(); d <- rv$d
    for(c in codes()) d[[c]][i] <- NA_integer_
    rv$d <- d; invalidate_result()
  }))
  output$book_view <- renderTable(rv$book)
  output$preview <- renderTable({req(rv$d); head(rv$d,100)})
  output$fragment <- renderText({rv$d$text[current()]})
  output$coded <- renderTable({req(rv$d); rv$d[current(),,drop=FALSE]})
  output$save <- downloadHandler(filename=function() "polarqual-corpus.csv",content=function(file) {
    req(rv$d); write.csv(rv$d,file,row.names=FALSE,na="NA",fileEncoding="UTF-8")
  })
  output$project_save <- downloadHandler(filename=function() "proyecto.polarqual",content=function(file) {
    req(rv$d,rv$book); save_project(file,rv$d,rv$book)
  })
  observeEvent(input$project_load,safe({
    p <- load_project(input$project_load$datapath)
    rv$d <- p$events; rv$book <- p$book
    updateTextAreaInput(session,"book",value=paste(p$book$code,p$book$definition,sep=" | ",collapse="\n"))
    invalidate_result()
  }))
  observe({ req(rv$book); updateSelectInput(session,"focal",choices=codes()); updateSelectInput(session,"target",choices=codes()) })
  trace_data <- reactive({
    req(rv$result,rv$d,input$focal,input$target)
    validate(need(abs(input$trace_lag)<=rv$result$configuration$m,"Retardo fuera del análisis"))
    retrieve_pairs(rv$d,codes(),input$focal,input$target,input$trace_lag)
  })
  output$trace <- renderTable(head(trace_data(),100))
  output$trace_save <- downloadHandler(filename=function() "fragmentos-privados.csv",content=function(file) {
    write.csv(trace_data(),file,row.names=FALSE,fileEncoding="UTF-8")
  })
  observeEvent(input$run,safe({
    req(rv$d,rv$book)
    if(!isTRUE(input$ack)) stop("Confirme la revision de la matriz y el estado experimental.")
    if(anyNA(rv$d[codes()])) stop("Hay unidades sin revisar. Complete la codificacion antes de calcular.")
    if(length(codes())>50) stop("Limite de 50 categorias en esta version")
    rv$result <- analyze_polar(rv$d,codes(),input$m,input$threshold)
  }))
  observeEvent(list(input$m,input$threshold),{rv$result <- NULL},ignoreInit=TRUE)
  output$status <- renderText({
    req(rv$result)
    paste("Pares focal/condicionada:",nrow(rv$result$vectors),
      "| Vectores no estimables:",sum(is.na(rv$result$vectors$radius)),
      "| Tablas con esperadas <5:",sum(rv$result$lags$sparse),
      "| Umbral descriptivo:",rv$result$configuration$threshold)
  })
  output$polar <- renderPlot({req(rv$result,input$focal); plot_polar(rv$result$vectors,input$focal,rv$result$configuration$threshold)})
  output$vectors <- renderTable({req(rv$result,input$focal); subset(rv$result$vectors,focal==input$focal)},digits=4)
  output$matrix <- renderTable({req(rv$result); rv$result$matrices[[input$field]]},rownames=TRUE,digits=4)
  output$lags <- renderTable({req(rv$result,input$focal); subset(rv$result$lags,focal==input$focal)},digits=4)
  output$export <- downloadHandler(filename=function() "polarqual-resultados.zip",content=function(file) {
    req(rv$result)
    dir <- tempfile("polarqual-"); dir.create(dir); on.exit(unlink(dir,recursive=TRUE),add=TRUE)
    write.csv(rv$result$vectors,file.path(dir,"vectors.csv"),row.names=FALSE)
    write.csv(rv$result$lags,file.path(dir,"lags.csv"),row.names=FALSE)
    for(n in names(rv$result$matrices)) write.csv(rv$result$matrices[[n]],file.path(dir,paste0(n,".csv")))
    write.csv(rv$book,file.path(dir,"codebook.csv"),row.names=FALSE)
    write.csv(rv$d[setdiff(names(rv$d),"text")],file.path(dir,"events.csv"),row.names=FALSE)
    writeLines(c(capture.output(dput(rv$result$configuration)),capture.output(sessionInfo())),file.path(dir,"configuration.txt"))
    zip::zipr(file,list.files(dir,full.names=TRUE))
  })
  observeEvent(input$agreement,safe({
    req(input$a,input$b,rv$book)
    read <- function(f) validate_events(read.csv(f$datapath,check.names=FALSE,colClasses=c(sequence="character")),codes())
    a <- read(input$a); b <- read(input$b)
    if(!identical(as.character(a$sequence),as.character(b$sequence)) || !identical(as.numeric(a$unit),as.numeric(b$unit))) stop("Las unidades no coinciden")
    rv$agreement <- do.call(rbind,lapply(codes(),function(c) cbind(code=c,cohen_binary(a[[c]],b[[c]]))))
  }))
  output$agreement_table <- renderTable(rv$agreement,digits=4)
}
shinyApp(ui,server)

# SPDX-License-Identifier: GPL-3.0-or-later
# Windows may start under the C locale when inherited locale settings are invalid.
if(.Platform$OS.type=="windows" && identical(Sys.getlocale("LC_CTYPE"),"C"))
  suppressWarnings(try(Sys.setlocale("LC_CTYPE",".UTF-8"),silent=TRUE))
library(shiny)
source("R/engine.R",local=TRUE)
source("R/corpus.R",local=TRUE)
source("R/dimensions.R",local=TRUE)
source("R/import.R",local=TRUE)
source("R/project.R",local=TRUE)
source("R/retrieval.R",local=TRUE)
options(shiny.maxRequestSize=20*1024^2)
ui <- navbarPage("PolarQUAL 0.4.2 experimental",
  header=tags$div(style="padding:12px;background:#eef5f5",
    "Version experimental: validacion metodologica completa pendiente. GPL-3.0; sin garantia."),
  tabPanel("Inicio",fluidPage(
    h2("Bienvenido a PolarQUAL"),
    p("Cree un proyecto, abra uno guardado o explore un ejemplo de la biblioteca."),
    fluidRow(column(4,wellPanel(h3("Proyecto"),
      actionButton("new_project","Crear proyecto nuevo"),
      fileInput("project_load","Abrir proyecto guardado",accept=c(".pq",".polarqual",".sqlite")),
      downloadButton("project_save","Guardar proyecto .pq"),
      helpText("Incluye corpus, categorías y resultados disponibles. Contiene datos sin cifrar."))),
      column(4,wellPanel(h3("Biblioteca de ejemplos"),
        p("Datos sintéticos para explorar la aplicación."),
        actionButton("demo","Cargar ejemplo breve"), br(), br(),
        actionButton("example_complete","Cargar ejemplo completo"),
        helpText("El ejemplo completo incluye seis entrevistas, categorías y resultados guardados."))),
      column(4,wellPanel(h3("Su proyecto"),textOutput("project_status"),
        h4("Pasos"),tags$ol(tags$li("Importe entrevistas en Corpus."),
          tags$li("Defina o importe categorías."),tags$li("Codifique las unidades."),
          tags$li("Calcule y guarde los resultados.")))))) ),
  tabPanel("Corpus",sidebarLayout(sidebarPanel(
    fileInput("files","Entrevistas TXT, MD o DOCX",multiple=TRUE,accept=c(".txt",".md",".docx")),
    helpText("Los archivos se añaden al corpus. Cada línea no vacía es una unidad."),
    h4("Añadir texto manualmente"),
    textInput("seq","Identificador","E01"),
    textAreaInput("raw","Texto: una unidad por linea",rows=8),
    actionButton("add","Agregar entrevista"), tags$hr(),
    fileInput("csv","Importar matriz ya codificada (CSV o XLSX)",accept=c(".csv",".xlsx")),
    helpText("La matriz sustituye el corpus actual; prepare antes las categorías."),
    downloadButton("save","Descargar matriz CSV")
  ),mainPanel(h3("Entrevistas y unidades"),
    p("Vista previa de hasta 100 unidades. NA indica que la categoría no se ha revisado."),
    tableOutput("preview")))),
  tabPanel("Categorías",sidebarLayout(sidebarPanel(
    fileInput("book_md","Importar libro de códigos Markdown (.md)",accept=c(".md",".markdown")),
    textAreaInput("book","Código | definición [| dimensión | exclusividad 0/1 | exhaustividad 0/1]",value="ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma",rows=6),
    actionButton("apply_book","Aplicar categorías"),
    helpText("Una categoría por línea; las dimensiones y restricciones son opcionales.")
  ),mainPanel(h3("Libro de categorías"),
    p("Importe un libro Markdown o edite la lista y pulse Aplicar categorías."),tableOutput("book_view")))),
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
  rv <- reactiveValues(d=NULL,book=NULL,result=NULL,agreement=NULL,restore_target=NULL,pending=NULL)
  safe <- function(expr) tryCatch(force(expr),error=function(e) showNotification(conditionMessage(e),type="error",duration=8))
  codes <- reactive({ req(rv$book); rv$book$code })
  invalidate_result <- function() { rv$result <- NULL; rv$agreement <- NULL; rv$restore_target <- NULL; updateCheckboxInput(session,"ack",value=FALSE) }
  replace_state <- function(p) {
    invalidate_result()
    rv$d <- p$events; rv$book <- p$book
    updateTextAreaInput(session,"book",value=format_book(p$book))
    if(!is.null(p$settings)) {
      same <- isTRUE(all.equal(isolate(input$m),p$settings$m)) &&
              isTRUE(all.equal(isolate(input$threshold),p$settings$threshold))
      if(!same) rv$restore_target <- p$settings
      updateNumericInput(session,"m",value=p$settings$m,max=max(20,p$settings$m))
      updateNumericInput(session,"threshold",value=p$settings$threshold)
    }
    rv$result <- p$result; rv$agreement <- p$agreement
  }
  request_replace <- function(p) {
    if(is.null(rv$d) && is.null(rv$book)) replace_state(p) else {
      rv$pending <- p
      showModal(modalDialog(title="Sustituir el proyecto actual",
        "Esta acción sustituirá el corpus, las categorías y los resultados de la sesión. Guarde el proyecto actual antes si desea conservarlo.",
        footer=tagList(actionButton("cancel_replace","Cancelar"),actionButton("confirm_replace","Sustituir"))))
    }
  }
  observeEvent(input$cancel_replace,{ rv$pending <- NULL; removeModal() })
  observeEvent(input$confirm_replace,{
    req(rv$pending); p <- rv$pending; rv$pending <- NULL
    replace_state(p); removeModal()
  })
  output$project_status <- renderText({
    if(is.null(rv$d)) return("Todavía no hay entrevistas cargadas.")
    paste(length(unique(rv$d$sequence)),"entrevistas |",nrow(rv$d),"unidades |",
      if(is.null(rv$book)) 0 else nrow(rv$book),"categorías |",
      if(is.null(rv$result)) "sin análisis guardado" else "análisis disponible")
  })
  observeEvent(input$new_project,{
    showModal(modalDialog(title="Nuevo proyecto",
      "Se borraran de la sesion el corpus, los codigos y los resultados actuales. Guarda el proyecto antes si deseas conservarlos.",
      footer=tagList(modalButton("Cancelar"),actionButton("confirm_new_project","Crear proyecto vacio"))))
  })
  observeEvent(input$confirm_new_project,{
    rv$d <- NULL; rv$book <- NULL; rv$pending <- NULL; invalidate_result()
    updateTextInput(session,"seq",value="E01")
    updateTextAreaInput(session,"raw",value="")
    updateTextAreaInput(session,"book",value="ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma")
    updateNumericInput(session,"m",value=5,max=20)
    updateNumericInput(session,"threshold",value=1.96)
    removeModal()
  })
  apply_book <- function(b) {
    if(!is.null(rv$d)) {
      old <- if(is.null(rv$book)) character() else rv$book$code
      removed <- setdiff(old,b$code)
      if(length(removed) && any(!is.na(as.matrix(rv$d[,removed,drop=FALSE]))))
        stop("No se pueden eliminar categorias con codificaciones guardadas. Conservelas en el archivo Markdown o cree un proyecto nuevo.")
      d <- rv$d[,setdiff(names(rv$d),removed),drop=FALSE]
      d <- add_codes(d,b$code)
      check_dimensions(d,b)
      rv$d <- d
    }
    rv$book <- b; invalidate_result()
  }
  observeEvent(input$apply_book,safe({ apply_book(parse_book(input$book)) }))
  observeEvent(input$book_md,safe({
    lines <- readLines(input$book_md$datapath,encoding="UTF-8",warn=FALSE)
    b <- parse_markdown_book(paste(lines,collapse="\n"))
    apply_book(b)
    updateTextAreaInput(session,"book",value=format_book(b))
    showNotification(paste("Libro importado:",nrow(b),"categorias"),type="message")
  }))
  append_docs <- function(d) {
    if(is.null(rv$book)) rv$book <- parse_book(input$book)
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
      read_interview(f$datapath[i],f$name[i])
    }))
    append_docs(d)
  }))
  observeEvent(input$csv,safe({
    b <- if(is.null(rv$book)) parse_book(input$book) else rv$book
    d <- read_event_matrix(input$csv$datapath,input$csv$name,b)
    request_replace(list(events=d,book=b,result=NULL,settings=NULL,agreement=NULL))
  }))
  observeEvent(input$demo,{
    b <- parse_book("ANS | Ansiedad\nAPO | Apoyo social\nCAL | Calma")
    # Deterministic synthetic data, not participant data.
    d <- do.call(rbind,lapply(1:4,function(i) {
      u <- 1:60
      data.frame(sequence=paste0("SIM",i),unit=u,text=paste("Unidad sintetica",u),
        ANS=as.integer((u+i)%%7<3),APO=as.integer((u+i+1)%%7<3),CAL=as.integer((u+i)%%5<2))
    }))
    request_replace(list(events=d,book=b,result=NULL,settings=NULL,agreement=NULL))
  })
  observeEvent(input$example_complete,safe({
    request_replace(load_project(file.path("examples","caso_completo","proyecto_ejemplo.pq")))
  }))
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
    check_dimensions(d,rv$book)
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
  output$project_save <- downloadHandler(filename=function() "proyecto.pq",content=function(file) {
    req(rv$d,rv$book,input$m,input$threshold)
    save_project(file,rv$d,rv$book,result=rv$result,
      settings=list(m=input$m,threshold=input$threshold),agreement=rv$agreement)
  })
  observeEvent(input$project_load,safe({
    request_replace(load_project(input$project_load$datapath))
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
    check_dimensions(rv$d,rv$book)
    rv$result <- analyze_polar(rv$d,codes(),input$m,input$threshold)
  }))
  observeEvent(list(input$m,input$threshold),{
    if(!is.null(rv$restore_target)) {
      if(isTRUE(all.equal(input$m,rv$restore_target$m)) &&
         isTRUE(all.equal(input$threshold,rv$restore_target$threshold))) rv$restore_target <- NULL
    } else if(!is.null(rv$result) &&
      (!isTRUE(all.equal(input$m,rv$result$configuration$m)) ||
       !isTRUE(all.equal(input$threshold,rv$result$configuration$threshold)))) rv$result <- NULL
  },ignoreInit=TRUE)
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
  observeEvent(list(input$a,input$b),{ rv$agreement <- NULL },ignoreInit=TRUE)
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

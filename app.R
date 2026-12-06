# SPDX-License-Identifier: GPL-3.0-or-later
# Windows may start under the C locale when inherited locale settings are invalid.
if(.Platform$OS.type=="windows" && identical(Sys.getlocale("LC_CTYPE"),"C"))
  suppressWarnings(try(Sys.setlocale("LC_CTYPE",".UTF-8"),silent=TRUE))
library(shiny)
source("R/engine.R",local=TRUE)
source("R/corpus.R",local=TRUE)
source("R/dimensions.R",local=TRUE)
source("R/import.R",local=TRUE)
source("R/library_examples.R",local=TRUE)
source("R/project.R",local=TRUE)
source("R/retrieval.R",local=TRUE)
options(shiny.maxRequestSize=20*1024^2)
app_version <- "0.4.4-dev"
ui <- navbarPage("PolarQUAL",id="workspace",
  header=tagList(
    tags$head(tags$style(HTML("
      body { background:#f3f5f7; color:#263642; }
      .navbar { margin-bottom:0; border-radius:0; background:#253d50; border:0; }
      .navbar-default .navbar-brand, .navbar-default .navbar-nav > li > a { color:#f7fafb; }
      .navbar-default .navbar-nav > li > a:hover, .navbar-default .navbar-nav > li > a:focus { color:#fff; background:#35556b; }
      .navbar-default .navbar-nav > .active > a, .navbar-default .navbar-nav > .active > a:hover { color:#fff; background:#42677d; }
      .navbar-default .navbar-nav > .open > a, .navbar-default .navbar-nav > .open > a:focus { color:#fff; background:#35556b; }
      @media (max-width:767px) {
        .navbar .navbar-nav { display:flex; flex-wrap:wrap; margin:0; }
        .navbar .navbar-nav > li { float:none; }
        .navbar .navbar-nav > li > a { padding:10px 12px; }
        .navbar .navbar-nav .open .dropdown-menu { position:absolute; background:#fff; box-shadow:0 6px 12px rgba(0,0,0,.2); }
      }
      .dropdown-menu > .bslib-nav-item { display:block; }
      .dropdown-menu > .bslib-nav-item > a { display:block; padding:8px 20px; color:#263642; white-space:nowrap; }
      .dropdown-menu > .bslib-nav-item > a:hover, .dropdown-menu > .bslib-nav-item > a:focus { text-decoration:none; background:#e9f1f3; }
      .pq-library summary { cursor:pointer; padding:8px 20px; color:#263642; list-style:none; }
      .pq-library summary::-webkit-details-marker { display:none; }
      .pq-library summary:hover, .pq-library summary:focus { background:#e9f1f3; }
      .pq-library summary::after { content:' ▸'; }
      .pq-library[open] summary::after { content:' ▾'; }
      .pq-library ul { list-style:none; padding:0 0 0 16px; margin:0; }
      .pq-library ul a { display:block; padding:7px 20px; color:#263642; white-space:nowrap; }
      .pq-library ul a:hover, .pq-library ul a:focus { text-decoration:none; background:#e9f1f3; }
      .pq-notice { padding:7px 15px; background:#e5eff0; font-size:12px; color:#405860; }
      .pq-summary { background:#fff; border:1px solid #d5dfe3; border-radius:4px; padding:20px; margin-top:18px; }
      .pq-busy { margin:12px 0; padding:12px; background:#e5eff0; border-left:4px solid #347a78; }
      .pq-busy[hidden] { display:none; }
      .pq-busy::before { content:''; display:inline-block; width:15px; height:15px; margin-right:8px; border:2px solid #9bb9bb; border-top-color:#24696a; border-radius:50%; vertical-align:-2px; animation:pq-spin .8s linear infinite; }
      @keyframes pq-spin { to { transform:rotate(360deg); } }
      @media (prefers-reduced-motion:reduce) { .pq-busy::before { animation:none; } }
      .well { background:#fff; border:1px solid #d5dfe3; box-shadow:none; }
    "))),
    tags$script(src="i18n.js"),
    tags$div(class="pq-notice",paste0("Versión ",app_version," en desarrollo: validación metodológica completa pendiente. GPL-3.0 o posterior; sin garantía."))),
  navbarMenu("Proyecto",
    bslib::nav_item(actionLink("new_project","Nuevo proyecto")),
    bslib::nav_item(actionLink("open_project","Abrir proyecto…")),
    bslib::nav_item(downloadLink("project_save","Guardar proyecto .pq…")),
    bslib::nav_item(actionLink("open_options","Opciones…")),
    bslib::nav_item(tags$details(class="pq-library",
      tags$summary(onclick="event.stopPropagation()","Biblioteca"),
      tags$ul(tags$li(actionLink("demo","Cargar ejemplo breve")),
              tags$li(actionLink("example_complete","Cargar ejemplo completo")),
              tags$li(actionLink("example_fap_osf","Cargar estudio FAP (OSF)")),
              tags$li(actionLink("example_fias_article","Cargar artículo FIAS (900 observaciones)")),
              tags$li(actionLink("example_mathdial","Cargar MathDial (artículo)")),
              tags$li(actionLink("example_talkmoves","Cargar TalkMoves (63 clases)")))))),
  navbarMenu("Entrevista",
    tabPanel("Resumen",fluidPage(
      div(class="pq-summary",h2("Proyecto actual"),textOutput("project_status"),
        p("Utilice Proyecto para crear, abrir o guardar un archivo .pq. La biblioteca de ejemplos está en Proyecto."),
        p("Continúe en Entrevista, Categorías, Codificación o Análisis mediante la barra superior."),
        helpText("El archivo de proyecto incluye los datos disponibles y no está cifrado."),
        actionButton("help_resumen","Ayuda de esta vista")) )),
  tabPanel("Corpus",sidebarLayout(sidebarPanel(
    actionButton("help_corpus","Ayuda de entrevistas"), tags$hr(),
    fileInput("files","Entrevistas TXT, MD o DOCX",multiple=TRUE,accept=c(".txt",".md",".docx")),
    helpText("TXT y MD: texto UTF-8, una unidad por línea. DOCX: una unidad por párrafo, sin tablas. Puede seleccionar varios archivos."),
    helpText("TXT y MD admiten una cabecera opcional; consulte Ayuda de entrevistas para ver el formato y un ejemplo."),
    h4("Añadir texto manualmente"),
    textInput("seq","Identificador","E01"),
    textAreaInput("raw","Texto: una unidad por linea",rows=8),
    actionButton("add","Agregar entrevista"), tags$hr(),
    h4("Datos de la entrevista"),
    selectInput("meta_seq","Entrevista",choices=NULL),
    textAreaInput("meta_edit","Cabecera: un campo por línea (Campo: valor)",rows=5,
      placeholder="Entrevistado: P01\nEntrevistador: Investigador\nFecha: 2026-01-01"),
    actionButton("save_metadata","Guardar cabecera"),
    helpText("Estos datos se guardan en el proyecto; no son unidades de análisis."), tags$hr(),
    h4("Editar texto de la entrevista"),
    selectInput("edit_seq","Entrevista que desea editar",choices=NULL),
    selectInput("edit_unit","Unidad que desea editar",choices=NULL),
    textAreaInput("edit_text","Texto de la unidad",rows=7),
    actionButton("save_interview_text","Guardar texto"),
    helpText("Al modificar una unidad, sus códigos se dejan sin revisar y los resultados se invalidan. Las demás unidades y la cabecera se conservan."),
    selectInput("interview_export_format","Formato de entrevista",choices=c("TXT (.txt)"="txt","Markdown (.md)"="md")),
    downloadButton("export_interview","Descargar entrevista"),
    helpText("Descarga solo la entrevista seleccionada y su cabecera, sin categorías ni resultados.")
  ),mainPanel(h3("Entrevistas y unidades"),
    p("Vista previa del texto de hasta 100 unidades."),
    tableOutput("preview"))))),
  tabPanel("Categorías",sidebarLayout(sidebarPanel(
    actionButton("help_categorias","Ayuda de categorías"), tags$hr(),
    fileInput("book_md","Importar libro de códigos Markdown (.md)",accept=c(".md",".markdown")),
    helpText("Archivo MD: lista CÓDIGO | definición o tabla con columnas Código y Definición. Consulte la ayuda para ver ejemplos."),
    textAreaInput("book","Código | definición [| dimensión | exclusividad 0/1 | exhaustividad 0/1]",value="",rows=6),
    actionButton("apply_book","Aplicar categorías"),
    helpText("Una categoría por línea; las dimensiones y restricciones son opcionales."),
    selectInput("book_export_format","Formato de categorías",choices=c("Markdown (.md)"="md","TXT (.txt)"="txt")),
    downloadButton("export_book","Descargar categorías"),
    helpText("Descarga el libro aplicado, sin entrevistas ni codificaciones.")
  ),mainPanel(h3("Libro de categorías"),
    p("Importe un libro Markdown o edite la lista y pulse Aplicar categorías."),tableOutput("book_view")))),
  tabPanel("Codificación",value="Codificacion",sidebarLayout(sidebarPanel(
    actionButton("help_codificacion","Ayuda de codificación"), tags$hr(),
    selectInput("sequence","Entrevista",choices=NULL),
    selectInput("unit","Unidad: seleccione el fragmento",choices=NULL),
    actionButton("previous_unit","← Anterior"), actionButton("next_unit","Siguiente →"),
    tags$hr(), checkboxGroupInput("present","Categorías presentes",choices=NULL),
    actionButton("mark","Confirmar codificación completa"),
    actionButton("unknown","Marcar unidad sin revisar"),
    helpText("Confirme para guardar las categorías seleccionadas y marcar las demás como ausentes. Sin revisar = NA."), tags$hr(),
    fileInput("csv","Importar matriz ya codificada (CSV o XLSX)",accept=c(".csv",".xlsx")),
    helpText("Columnas: sequence, unit, text (opcional) y una por código aplicado, con valores 0, 1 o NA. En XLSX se usa la primera hoja."),
    helpText("La matriz sustituye el corpus actual; aplique antes las categorías."),
    selectInput("coding_export_format","Formato de codificación",choices=c("CSV (.csv)"="csv","TXT (.txt)"="txt","Markdown (.md)"="md")),
    downloadButton("save","Descargar codificación"),
    helpText("CSV se puede volver a importar. TXT contiene datos separados por comas; MD es una tabla de consulta y no se puede importar como matriz.")
  ),mainPanel(h3("Fragmento seleccionado"),
    p("Seleccione una entrevista y una unidad; el texto cambia automáticamente."),
    tags$div(style="white-space:pre-wrap; font-size:1.2em; line-height:1.6; padding:20px; background:#f3f8f8; border-left:4px solid #347a78;",textOutput("fragment")),
    h4("Estado de codificación"),tableOutput("coded")))),
  tabPanel("Análisis",value="Analisis",sidebarLayout(sidebarPanel(
    actionButton("help_analisis","Ayuda de análisis"), tags$hr(),
    h4("Antes de calcular"),
    tags$ol(tags$li("Importe entrevistas y aplique un libro de categorías."),
      tags$li("Revise y confirme todas las unidades en Codificación."),
      tags$li("Seleccione los retardos y el umbral; revise la matriz."),
      tags$li("Acepte el aviso experimental y pulse Calcular.")),
    numericInput("m","Retardos por dirección",5,min=1,max=20,step=1),
    numericInput("threshold","Umbral vectorial convencional",1.96,min=0,step=.01),
    checkboxInput("ack","Acepto que el motor es experimental y he revisado la matriz",FALSE),
    actionButton("run","Calcular"),
    tags$div(id="analysis_busy",class="pq-busy",role="status",`aria-live`="polite",hidden="hidden",
      "Calculando el análisis… Puede tardar unos momentos."),
    selectInput("focal","Categoría focal",choices=NULL),
    selectInput("field","Matrices que desea ver",multiple=TRUE,selected="prospective",
      choices=stats::setNames(c("prospective","retrospective","radius","angle","quadrant","above_threshold"),
        c("Prospectiva","Retrospectiva","Radio",paste0(intToUtf8(193),"ngulo"),"Cuadrante","Supera umbral"))),
    helpText("El cálculo genera todas las matrices; elija cuáles mostrar."),
    downloadButton("export","Exportar resultados ZIP"),
    helpText("El ZIP incluye todas las matrices, vectores, retardos, gráficos PNG, categorías, matriz codificada y configuración del análisis. No incluye los textos de las entrevistas; para guardar también entrevistas y cabeceras, utilice el proyecto .pq.")
  ),mainPanel(h3("Preparación del análisis"),uiOutput("analysis_readiness"),
    tableOutput("pending_units"),tags$hr(),
    h3("Resultados"),textOutput("status"),plotOutput("polar",height="500px"),
    h4("Vectores"),tableOutput("vectors"),h4("Matrices"),uiOutput("matrices"),
    h4("Retardos"),tableOutput("lags"),
    h4("Recuperar fragmentos"),selectInput("target","Categoría condicionada",choices=NULL),
    numericInput("trace_lag","Retardo",1,min=-20,max=20,step=1),
    tableOutput("trace"), downloadButton("trace_save","Exportar fragmentos CSV")))),
  tabPanel("Acuerdo",sidebarLayout(sidebarPanel(
    actionButton("help_acuerdo","Ayuda de acuerdo"), tags$hr(),
    fileInput("a","Matriz codificador A"),
    fileInput("b","Matriz codificador B"),
    actionButton("agreement","Calcular kappa por código")
  ),mainPanel(helpText("CSV con sequence, unit y categorias binarias. Se exige coincidencia exacta de unidades."),tableOutput("agreement_table")))),
  navbarMenu("Ayuda",bslib::nav_item(actionLink("help_general","Ayuda general")))
)
server <- function(input,output,session) {
  observeEvent(input$open_options,{
    lang <- if(identical(input$pref_language,"en")) "en" else "es"
    showModal(modalDialog(title="Opciones",
      selectInput("language","Idioma",choices=stats::setNames(c("es","en"),c(paste0("Espa",intToUtf8(241),"ol"),"English")),selected=lang),
      helpText(paste("Versión de PolarQUAL:",app_version)),
      helpText("El idioma se recuerda en este navegador."),footer=modalButton("Cerrar")))
  })
  observeEvent(input$language,{
    req(input$language %in% c("es","en"))
    session$sendCustomMessage("pq-language",input$language)
  },ignoreInit=TRUE)
  help_content <- list(
    general=list(title="Ayuda general",body=tagList(
      p("PolarQUAL organiza entrevistas y categorías para revisar y analizar secuencias."),
      tags$ol(tags$li("En Proyecto, cree o abra un .pq; en Biblioteca puede probar datos sintéticos."),
        tags$li("En Entrevista → Corpus, añada entrevistas y complete sus cabeceras."),
        tags$li("En Categorías, importe o defina el libro de códigos."),
        tags$li("En Codificación, revise cada unidad y confirme sus categorías."),
        tags$li("En Análisis, complete los pasos indicados y calcule.")),
      p("Guarde el .pq con frecuencia. Contiene texto, cabeceras y resultados disponibles sin cifrar."),
      p("El motor es experimental: sus resultados requieren revisión metodológica."),
      p(tags$a("Código fuente y documentación en GitHub",href="https://github.com/ppmena/PolarQUAL",target="_blank",rel="noopener noreferrer")),
      p("PolarQUAL se distribuye bajo GNU GPL versión 3 o posterior. Puedes usarlo, estudiarlo, modificarlo y distribuirlo, incluso comercialmente, conforme a sus condiciones. La autoría se conserva y las versiones derivadas distribuidas deben mantener una licencia compatible y ofrecer el código fuente."),
      p(tags$a("Consultar la licencia completa",href="https://github.com/ppmena/PolarQUAL/blob/main/LICENSE",target="_blank",rel="noopener noreferrer")))),
    resumen=list(title="Ayuda: resumen",body=tagList(
      p("El resumen muestra el número de entrevistas, unidades y categorías y si hay un análisis disponible."),
      p("El menú Proyecto permite crear, abrir y guardar proyectos y acceder a los ejemplos."))),
    corpus=list(title="Ayuda: entrevistas",body=tagList(
      p("Añada archivos TXT, MD o DOCX, o escriba una entrevista manualmente con un identificador único."),
      tags$ul(
        tags$li("TXT y MD: guarde el texto en UTF-8 y escriba una unidad por línea. Las líneas vacías no se importan, pero dejan huecos en la numeración que afectan a los retardos."),
        tags$li("MD: se importa como texto; su sintaxis Markdown no se interpreta. Prepare cada unidad en una sola línea."),
        tags$li("DOCX: cada párrafo no vacío es una unidad. Utilice un documento sencillo sin tablas ni otros elementos no admitidos; conviértalo a TXT si se rechaza."),
        tags$li("Cada archivo es una entrevista independiente y su nombre sin extensión se usa como identificador. Use nombres distintos y mantenga el orden original.")),
      p("Cabecera opcional para TXT y MD: colóquela al comienzo entre dos líneas con --- y escriba un campo por línea con el formato Campo: valor. La cabecera no se convierte en unidades; no se reconoce en DOCX."),
      p("Ejemplo de archivo TXT o MD:"),
      tags$pre("---\nEntrevistado: P01\nEntrevistador: Ana\nFecha: 2026-01-02\n---\n\nMe preocupa no llegar a tiempo.\nMi hermana me ayuda a organizarme."),
      p("En este ejemplo se importan dos unidades. Los nombres de los campos son personalizables y se guardan en el proyecto .pq."),
      p("Seleccione una entrevista en Editar texto de la entrevista y descárguela en TXT o MD para exportar su texto y cabecera sin codificaciones. Cada unidad debe ser no vacía y ocupar una sola línea; si contiene saltos de línea, corríjala antes de exportar."),
      p("Seleccione una entrevista para revisar su cabecera y pulse Guardar cabecera. La tabla muestra únicamente identificador, unidad y texto."),
      p("En Editar texto de la entrevista, seleccione una unidad, corrija el fragmento y pulse Guardar texto. Si ya estaba codificada, confirme que desea revisarla de nuevo."))),
    categorias=list(title="Ayuda: categorías",body=tagList(
      p("Importe un libro Markdown o escriba una categoría por línea con el formato CÓDIGO | definición y pulse Aplicar categorías."),
      p("El archivo MD puede contener una lista o una tabla Markdown. Ejemplo de lista:"),
      tags$pre("- ANS | Expresión de ansiedad\n- APO | Referencia a apoyo social"),
      p("Ejemplo de tabla Markdown:"),
      tags$pre("| Código | Definición |\n| --- | --- |\n| ANS | Expresión de ansiedad |\n| APO | Referencia a apoyo social |"),
      p("Los códigos deben ser únicos, comenzar por una letra ASCII y contener solo letras, números o guiones bajos. Las definiciones no admiten barras verticales ni saltos de línea."),
      p("Las dimensiones y sus reglas son opcionales. Añadir categorías crea valores sin revisar en las unidades existentes."),
      p("Si usa dimensiones, incluya también Exclusividad y Exhaustividad: 1 activa la regla y 0 la desactiva. El libro define categorías, pero no codifica entrevistas."),
      p("Descargar categorías exporta el libro aplicado en MD o TXT, con sus definiciones y reglas, sin datos de entrevistas. Para volver a importarlo como archivo, elija MD."))),
    codificacion=list(title="Ayuda: codificación",body=tagList(
      p("Seleccione una entrevista y una unidad. Lea el fragmento, marque las categorías presentes y confirme la codificación completa."),
      p("Confirmar establece 1 para las categorías marcadas y 0 para las demás; Marcar unidad sin revisar restaura los valores desconocidos."),
      p("También puede importar una matriz CSV o XLSX ya codificada o descargarla como CSV."),
      p("Antes de importar, aplique el libro de categorías. El CSV debe usar UTF-8 y comas; el XLSX se lee de la primera hoja. Ejemplo con categorías ANS y APO:"),
      tags$pre("sequence,unit,text,ANS,APO\nE01,1,Me preocupa llegar tarde,1,0\nE01,2,Mi hermana me ayuda,0,1"),
      p("sequence identifica la entrevista y unit es un entero positivo. text es opcional; cada categoría aplicada necesita su columna exacta. Use 1 para presencia, 0 para ausencia y NA para sin revisar."),
      p("La importación sustituye el corpus actual tras confirmarlo. Guarde antes el proyecto para conservar entrevistas, cabeceras y resultados. Descargar codificación exporta unidades, textos y códigos, pero no cabeceras ni resultados. CSV se puede importar de nuevo; TXT contiene datos separados por comas y MD es una tabla de consulta."))),
    analisis=list(title="Ayuda: análisis",body=tagList(
      p("Antes de calcular, revise la lista de unidades pendientes y complételas en Codificación. Configure retardos y umbral, revise la matriz y acepte el aviso experimental."),
      p("Las unidades sin revisar no se eliminan automáticamente. Al cambiar la codificación o los parámetros debe calcularse el análisis de nuevo."),
      p("Los vectores, matrices y fragmentos permiten explorar resultados; el motor aún no cuenta con validación metodológica completa."))),
    acuerdo=list(title="Ayuda: acuerdo",body=tagList(
      p("Cargue dos matrices CSV con identificadores de entrevista, unidad y categorías binarias iguales para ambos codificadores."),
      p("Pulse Calcular kappa por código para obtener el número de unidades, el acuerdo y el kappa de cada categoría.")))
  )
  for(id in names(help_content)) local({
    key <- id
    observeEvent(input[[paste0("help_",key)]], {
      entry <- help_content[[key]]
      showModal(modalDialog(title=entry$title,entry$body,easyClose=TRUE,footer=modalButton("Cerrar")))
    })
  })
  rv <- reactiveValues(d=NULL,book=NULL,result=NULL,agreement=NULL,restore_target=NULL,pending=NULL,edit_pending=NULL,metadata=empty_interview_metadata())
  safe <- function(expr) tryCatch(force(expr),error=function(e) showNotification(conditionMessage(e),type="error",duration=8))
  codes <- reactive({ req(rv$book); rv$book$code })
  pending_coding <- reactive({
    if(is.null(rv$d) || is.null(rv$book)) return(NULL)
    cols <- rv$book$code
    missing <- is.na(rv$d[,cols,drop=FALSE])
    indices <- which(rowSums(missing)>0)
    data.frame(Entrevista=rv$d$sequence[indices],Unidad=rv$d$unit[indices],
      Fragmento=rv$d$text[indices],
      `Categorías sin revisar`=vapply(indices,function(i) paste(cols[missing[i,]],collapse=", "),""),
      check.names=FALSE,stringsAsFactors=FALSE)
  })
  output$analysis_readiness <- renderUI({
    if(is.null(rv$d)) return(tags$p("Añada entrevistas en Corpus o cargue un proyecto desde el menú Proyecto."))
    if(is.null(rv$book)) return(tags$p("Importe o aplique categorías en la pestaña Categorías antes de codificar."))
    if(nrow(rv$book)>50) return(tags$p("El análisis admite hasta 50 categorías en esta versión."))
    pending <- pending_coding()
    if(nrow(pending)>0) return(tagList(
      tags$p(strong(paste(nrow(pending),if(nrow(pending)==1) "unidad pendiente de codificar." else "unidades pendientes de codificar."))),
      tags$p("En Codificación, seleccione cada entrevista y unidad de la lista, revise sus categorías y confirme la codificación. El análisis se activará cuando no queden valores sin revisar."),
      tags$p("Las unidades no se excluyen automáticamente: omitirlas puede alterar el orden y los retardos.")))
    if(!isTRUE(input$ack)) return(tags$p("La codificación está completa. Revise la matriz, configure los parámetros y marque la casilla de aceptación para calcular."))
    tags$p("La codificación está completa. Pulse Calcular para iniciar el análisis.")
  })
  output$pending_units <- renderTable({
    pending <- pending_coding()
    req(!is.null(pending),nrow(pending)>0)
    pending
  },striped=TRUE,hover=TRUE,spacing="s",sanitize.text.function=htmltools::htmlEscape)
  invalidate_result <- function() { rv$result <- NULL; rv$agreement <- NULL; rv$restore_target <- NULL; updateCheckboxInput(session,"ack",value=FALSE) }
  replace_state <- function(p) {
    invalidate_result()
    rv$edit_pending <- NULL
    rv$d <- p$events; rv$book <- p$book
    rv$metadata <- if(is.null(p$metadata)) empty_interview_metadata() else p$metadata
    updateTextAreaInput(session,"book",value=if(is.null(p$book)) "" else format_book(p$book))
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
    if(is.null(rv$d)) return(paste("Sin entrevistas |",if(is.null(rv$book)) 0 else nrow(rv$book),"categorías"))
    paste(length(unique(rv$d$sequence)),"entrevistas |",nrow(rv$d),"unidades |",
      if(is.null(rv$book)) 0 else nrow(rv$book),"categorías |",
      if(is.null(rv$result)) "sin análisis guardado" else "análisis disponible")
  })
  observeEvent(input$open_project,{
    showModal(modalDialog(title="Abrir proyecto",
      fileInput("project_load","Seleccione un proyecto .pq",accept=c(".pq",".polarqual",".sqlite")),
      helpText("Se abrirá el proyecto seleccionado; si hay trabajo en la sesión podrá confirmar antes de sustituirlo."),
      footer=modalButton("Cerrar")))
  })
  observeEvent(input$new_project,{
    showModal(modalDialog(title="Nuevo proyecto",
      "Se borraran de la sesion el corpus, los codigos y los resultados actuales. Guarda el proyecto antes si deseas conservarlos.",
      footer=tagList(modalButton("Cancelar"),actionButton("confirm_new_project","Crear proyecto vacio"))))
  })
  observeEvent(input$confirm_new_project,{
    rv$d <- NULL; rv$book <- NULL; rv$pending <- NULL; rv$edit_pending <- NULL; rv$metadata <- empty_interview_metadata(); invalidate_result()
    updateTextInput(session,"seq",value="E01")
    updateTextAreaInput(session,"raw",value="")
    updateTextAreaInput(session,"book",value="")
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
  append_docs <- function(d,metadata=empty_interview_metadata()) {
    current_codes <- if(is.null(rv$book)) character() else rv$book$code
    d <- add_codes(d,current_codes)
    if(!is.null(rv$d)) {
      if(any(d$sequence %in% rv$d$sequence)) stop("Identificador de entrevista duplicado")
      d <- rbind(rv$d,d)
    }
    d <- validate_events(d,current_codes)
    all_metadata <- validate_interview_metadata(rbind(rv$metadata,metadata),d)
    rv$d <- d; rv$metadata <- all_metadata; invalidate_result()
  }
  observeEvent(input$add,safe({ append_docs(segment_lines(input$raw,input$seq)) }))
  observeEvent(input$files,safe({
    f <- input$files
    docs <- lapply(seq_len(nrow(f)),function(i) read_interview(f$datapath[i],f$name[i]))
    metadata <- do.call(rbind,lapply(docs,function(d) {
      m <- attr(d,"interview_metadata"); if(is.null(m)) empty_interview_metadata() else m
    }))
    docs <- lapply(docs,function(d) { attr(d,"interview_metadata") <- NULL; d })
    append_docs(do.call(rbind,docs),metadata)
  }))
  observe({
    req(rv$d)
    choices <- unique(rv$d$sequence); sel <- isolate(input$meta_seq)
    updateSelectInput(session,"meta_seq",choices=choices,selected=if(length(sel)&&sel %in% choices) sel else choices[1])
  })
  observe({
    req(rv$d,input$meta_seq,input$meta_seq %in% rv$d$sequence)
    rows <- rv$metadata; rows <- rows[rows$sequence==input$meta_seq,,drop=FALSE]
    updateTextAreaInput(session,"meta_edit",value=if(nrow(rows)) paste(paste0(rows$field,": ",rows$value),collapse="\n") else "")
  })
  observeEvent(input$save_metadata,safe({
    req(rv$d,input$meta_seq)
    lines <- strsplit(input$meta_edit,"\n",fixed=TRUE)[[1]]
    parsed <- parse_interview_header(c("---",lines,"---"),input$meta_seq)$metadata
    all_metadata <- rbind(rv$metadata[rv$metadata$sequence!=input$meta_seq,,drop=FALSE],parsed)
    rv$metadata <- validate_interview_metadata(all_metadata,rv$d)
    showNotification("Cabecera guardada en la sesión. Guarde el proyecto .pq para conservarla.",type="message")
  }))
  observe({
    choices <- if(is.null(rv$d)) character() else unique(rv$d$sequence)
    sel <- isolate(input$edit_seq)
    updateSelectInput(session,"edit_seq",choices=choices,selected=if(length(sel) && sel %in% choices) sel else if(length(choices)) choices[1] else character())
  })
  observe({
    choices <- if(is.null(rv$d) || is.null(input$edit_seq)) numeric() else rv$d$unit[rv$d$sequence==input$edit_seq]
    sel <- isolate(input$edit_unit)
    updateSelectInput(session,"edit_unit",choices=as.character(choices),selected=if(length(sel) && sel %in% as.character(choices)) sel else if(length(choices)) as.character(choices[1]) else character())
  })
  observeEvent(list(input$edit_seq,input$edit_unit),{
    d <- isolate(rv$d)
    if(is.null(d) || is.null(input$edit_seq) || is.null(input$edit_unit)) return()
    i <- which(d$sequence==input$edit_seq & d$unit==suppressWarnings(as.numeric(input$edit_unit)))
    if(length(i)==1) updateTextAreaInput(session,"edit_text",value=d$text[i])
  },ignoreInit=FALSE)
  apply_interview_edit <- function(edit) {
    req(rv$d)
    i <- which(rv$d$sequence==edit$sequence & rv$d$unit==edit$unit)
    if(length(i)!=1 || !identical(rv$d[i,,drop=FALSE],edit$before))
      stop("La unidad cambió mientras se editaba. Vuelva a seleccionarla y revise el texto.")
    d <- rv$d; d$text[i] <- edit$text
    code_names <- if(is.null(rv$book)) character() else rv$book$code
    for(code in code_names) d[[code]][i] <- NA_integer_
    rv$d <- d; invalidate_result()
    showNotification("Texto actualizado. Guarde el proyecto .pq para conservarlo.",type="message")
  }
  observeEvent(input$save_interview_text,safe({
    req(rv$d,input$edit_seq,input$edit_unit)
    i <- which(rv$d$sequence==input$edit_seq & rv$d$unit==suppressWarnings(as.numeric(input$edit_unit)))
    if(length(i)!=1) stop("Seleccione una unidad válida para editar.")
    text <- input$edit_text
    if(is.null(text) || length(text)!=1 || is.na(text) || !nzchar(trimws(text))) stop("El texto de la unidad no puede estar vacío.")
    if(identical(text,rv$d$text[i])) {
      showNotification("El texto no ha cambiado.",type="message"); return()
    }
    edit <- list(sequence=rv$d$sequence[i],unit=rv$d$unit[i],text=text,before=rv$d[i,,drop=FALSE])
    code_names <- if(is.null(rv$book)) character() else rv$book$code
    if(length(code_names) && any(!is.na(unlist(rv$d[i,code_names,drop=FALSE])))) {
      rv$edit_pending <- edit
      showModal(modalDialog(title="Revisar la codificación",
        "Al guardar, los códigos de esta unidad quedarán sin revisar y se borrarán los resultados calculados. Las demás unidades no cambian.",
        footer=tagList(actionButton("cancel_interview_edit","Cancelar"),actionButton("confirm_interview_edit","Guardar y revisar"))))
    } else apply_interview_edit(edit)
  }))
  observeEvent(input$cancel_interview_edit,{ rv$edit_pending <- NULL; removeModal() })
  observeEvent(input$confirm_interview_edit,safe({
    req(rv$edit_pending); edit <- rv$edit_pending; rv$edit_pending <- NULL
    removeModal(); apply_interview_edit(edit)
  }))
  output$export_interview <- downloadHandler(
    filename=function() {
      req(input$edit_seq)
      ext <- if(identical(input$interview_export_format,"md")) "md" else "txt"
      paste0(gsub("[^A-Za-z0-9_-]","_",input$edit_seq),".",ext)
    },
    content=function(file) {
      tryCatch(write_interview_text(file,rv$d,rv$metadata,input$edit_seq),error=function(e) {
        showNotification(conditionMessage(e),type="error",duration=8); stop(e)
      })
    },contentType="application/octet-stream")
  output$export_book <- downloadHandler(filename=function() paste0("categorias.",if(identical(input$book_export_format,"txt")) "txt" else "md"),content=function(file) {
    req(rv$book)
    lines <- strsplit(format_book(rv$book),"\n",fixed=TRUE)[[1]]
    writeLines(enc2utf8(c("# Categorías",paste0("- ",lines))),file,useBytes=TRUE)
  },contentType="application/octet-stream")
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
  observeEvent(input$example_fap_osf,safe({
    request_replace(load_faprs_osf_example())
    showNotification("Secuencias FAPRS cargadas desde OSF. Revise las cabeceras, configure retardos y ejecute el análisis.",
      type="message",duration=8)
  }))
  observeEvent(input$example_fias_article,safe({
    request_replace(load_fias_chinese_article_example())
    showNotification("Secuencia FIAS publicada cargada: 900 observaciones y 899 pares.", type="message", duration=8)
  }))
  observeEvent(input$example_mathdial,safe({
    request_replace(load_mathdial_article_example())
    showNotification("Conjunto de prueba MathDial cargado para reanálisis de turnos.", type="message", duration=8)
  }))
  observeEvent(input$example_talkmoves,safe({
    request_replace(load_talkmoves_article_example())
    showNotification("Subconjunto TalkMoves cargado: 63 clases para reanálisis secuencial.", type="message", duration=8)
  }))
  observe({
    req(rv$d)
    choices <- unique(rv$d$sequence)
    sel <- isolate(input$sequence)
    updateSelectInput(session,"sequence",choices=choices,selected=if(length(sel)&&sel %in% choices) sel else choices[1])
  })
  observe({
    req(rv$d,input$sequence)
    rows <- rv$d[rv$d$sequence==input$sequence,,drop=FALSE]
    req(nrow(rows)>0)
    choices <- rows$unit
    labels <- paste0(choices," — ",substr(gsub("[\r\n]+"," ",rows$text),1,90))
    sel <- isolate(input$unit)
    updateSelectInput(session,"unit",choices=stats::setNames(choices,labels),selected=if(length(sel)&&sel %in% choices) sel else choices[1])
  })
  move_unit <- function(offset) {
    req(rv$d,input$sequence,input$unit)
    units <- rv$d$unit[rv$d$sequence==input$sequence]
    i <- match(as.numeric(input$unit),units)
    if(!is.na(i)) updateSelectInput(session,"unit",selected=units[max(1,min(length(units),i+offset))])
  }
  observeEvent(input$previous_unit,move_unit(-1L))
  observeEvent(input$next_unit,move_unit(1L))
  current <- reactive({
    req(rv$d,input$sequence,input$unit)
    i <- which(rv$d$sequence==input$sequence & rv$d$unit==as.numeric(input$unit))
    req(length(i)==1); i
  })
  observe({
    req(rv$d,rv$book)
    i <- current()
    z <- unlist(rv$d[i,codes(),drop=FALSE])
    updateCheckboxGroupInput(session,"present",choices=stats::setNames(codes(),paste(codes(),rv$book$definition,sep=" — ")),selected=names(z)[which(z==1)])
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
  output$preview <- renderTable({req(rv$d); head(rv$d[,c("sequence","unit","text"),drop=FALSE],100)},sanitize.text.function=htmltools::htmlEscape)
  output$fragment <- renderText({req(rv$d); rv$d$text[current()]})
  output$coded <- renderTable({req(rv$d); rv$d[current(),,drop=FALSE]})
  output$save <- downloadHandler(filename=function() {
    format <- if(isTRUE(input$coding_export_format %in% c("csv","txt","md"))) input$coding_export_format else "csv"
    paste0("polarqual-codificacion.",format)
  },content=function(file) {
    req(rv$d)
    format <- if(isTRUE(input$coding_export_format %in% c("csv","txt","md"))) input$coding_export_format else "csv"
    if(format=="md") write_coding_markdown(file,rv$d) else write.csv(rv$d,file,row.names=FALSE,na="NA",fileEncoding="UTF-8")
  })
  output$project_save <- downloadHandler(filename=function() "proyecto.pq",content=function(file) {
    req(input$m,input$threshold)
    save_project(file,rv$d,rv$book,result=rv$result,
      settings=list(m=input$m,threshold=input$threshold),agreement=rv$agreement,metadata=rv$metadata)
  })
  observeEvent(input$project_load,safe({
    p <- load_project(input$project_load$datapath)
    removeModal()
    request_replace(p)
  }))
  observe({ req(rv$book); updateSelectInput(session,"focal",choices=codes()); updateSelectInput(session,"target",choices=codes()) })
  matrix_choices <- reactive({
    values <- c("prospective","retrospective","radius","angle","quadrant","above_threshold")
    labels <- if(identical(input$pref_language,"en")) c("Prospective","Retrospective","Radius","Angle","Quadrant","Above threshold") else
      c("Prospectiva","Retrospectiva","Radio",paste0(intToUtf8(193),"ngulo"),"Cuadrante","Supera umbral")
    stats::setNames(values,labels)
  })
  observeEvent(input$pref_language,{
    updateSelectInput(session,"field",choices=matrix_choices(),selected=isolate(input$field))
  },ignoreNULL=FALSE)
  focal_display <- reactive({
    req(rv$book)
    selected <- input$focal
    if(length(selected)==1L && !is.na(selected) && selected %in% rv$book$code) selected else rv$book$code[1]
  })
  trace_data <- reactive({
    req(rv$result,rv$d,input$focal,input$target)
    validate(need(abs(input$trace_lag)<=rv$result$configuration$m,"Retardo fuera del análisis"))
    retrieve_pairs(rv$d,codes(),input$focal,input$target,input$trace_lag)
  })
  output$trace <- renderTable(head(trace_data(),100))
  output$trace_save <- downloadHandler(filename=function() "fragmentos-privados.csv",content=function(file) {
    write.csv(trace_data(),file,row.names=FALSE,fileEncoding="UTF-8")
  })
  observeEvent(input$run,{
    on.exit(session$sendCustomMessage("analysis-busy",FALSE),add=TRUE)
    safe({
    req(rv$d,rv$book)
    if(!isTRUE(input$ack)) stop("Confirme la revision de la matriz y el estado experimental.")
    if(anyNA(rv$d[codes()])) stop("Hay unidades sin revisar. Complete la codificacion antes de calcular.")
    if(length(codes())>50) stop("Limite de 50 categorias en esta version")
    check_dimensions(rv$d,rv$book)
    rv$result <- analyze_polar(rv$d,codes(),input$m,input$threshold)
    })
  })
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
  output$polar <- renderPlot({req(rv$result); input$run; plot_polar(rv$result$vectors,focal_display(),rv$result$configuration$threshold,
    language=if(identical(input$pref_language,"en")) "en" else "es")})
  output$vectors <- renderTable({req(rv$result); subset(rv$result$vectors,focal==focal_display())},digits=4)
  for(field in c("prospective","retrospective","radius","angle","quadrant","above_threshold")) local({
    key <- field
    output[[paste0("matrix_",key)]] <- renderTable({req(rv$result); rv$result$matrices[[key]]},rownames=TRUE,digits=4)
  })
  output$matrices <- renderUI({
    req(rv$result)
    choices <- matrix_choices()
    selected <- intersect(input$field,unname(choices))
    if(!length(selected)) return(tags$p("Seleccione al menos una matriz para mostrarla."))
    tagList(lapply(selected,function(key) tagList(
      h5(names(choices)[match(key,choices)]),tableOutput(paste0("matrix_",key)))))
  })
  output$lags <- renderTable({req(rv$result); subset(rv$result$lags,focal==focal_display())},digits=4)
  output$export <- downloadHandler(filename=function() "polarqual-resultados.zip",content=function(file) {
    req(rv$result)
    dir <- tempfile("polarqual-"); dir.create(dir); on.exit(unlink(dir,recursive=TRUE),add=TRUE)
    write.csv(rv$result$vectors,file.path(dir,"vectors.csv"),row.names=FALSE)
    write.csv(rv$result$lags,file.path(dir,"lags.csv"),row.names=FALSE)
    for(n in names(rv$result$matrices)) write.csv(rv$result$matrices[[n]],file.path(dir,paste0(n,".csv")))
    write.csv(rv$book,file.path(dir,"codebook.csv"),row.names=FALSE)
    write.csv(rv$d[setdiff(names(rv$d),"text")],file.path(dir,"events.csv"),row.names=FALSE)
    writeLines(c(capture.output(dput(rv$result$configuration)),capture.output(sessionInfo())),file.path(dir,"configuration.txt"))
    plots_dir <- file.path(dir,"graficos"); dir.create(plots_dir)
    write_graph <- function(focal) {
      grDevices::png(file.path(plots_dir,paste0(focal,".png")),width=1200,height=1200,res=144)
      on.exit(grDevices::dev.off(),add=TRUE)
      plot_polar(rv$result$vectors,focal,rv$result$configuration$threshold,
        language=if(identical(input$pref_language,"en")) "en" else "es")
    }
    for(focal in codes()) write_graph(focal)
    archive <- file.path(normalizePath(dirname(file),mustWork=TRUE),basename(file))
    zip::zipr(archive,files=list.files(dir,recursive=TRUE),root=dir,mode="mirror")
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

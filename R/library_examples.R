# SPDX-License-Identifier: GPL-3.0-or-later

# Retrieve the authors' public OSF workbook at use time. The raw workbook is
# intentionally not redistributed because OSF does not state a data license.
load_faprs_osf_example <- function() {
  url <- paste0(
    "https://files.us.osf.io/v1/resources/rw26b/providers/osfstorage/",
    "5e0a52761a65e9005c7205db"
  )
  expected_md5 <- "db535afc6def98dfba6dfa41f50b4597"
  path <- tempfile(fileext = ".xlsx")
  on.exit(unlink(path), add = TRUE)
  utils::download.file(url, path, mode = "wb", quiet = TRUE, method = "auto")
  actual_md5 <- unname(tools::md5sum(path))
  if (!identical(tolower(actual_md5), expected_md5))
    stop("El archivo descargado de OSF no coincide con la huella publicada.")

  codebook <- readxl::read_excel(path, sheet = "CODE BOOK", col_types = "text")
  code_col <- "FAPRS Codes"
  number_col <- "Code Sequence Number Transformed from FAPRS"
  if (!all(c(code_col, number_col) %in% names(codebook)))
    stop("El libro de códigos de OSF tiene un formato inesperado.")
  codebook <- codebook[!is.na(codebook[[code_col]]) & !is.na(codebook[[number_col]]), , drop = FALSE]
  codes <- trimws(as.character(codebook[[code_col]]))
  numbers <- suppressWarnings(as.integer(codebook[[number_col]]))
  if (!length(codes) || anyNA(numbers) || anyDuplicated(codes) || anyDuplicated(numbers))
    stop("No se pudo interpretar el libro de códigos FAPRS de OSF.")

  definitions <- c(
    CRB1 = "Conducta clínicamente relevante del cliente tipo 1 (problema en sesión).",
    TRB1 = "Respuesta eficaz del terapeuta a una CRB1.",
    CRB2 = "Conducta clínicamente relevante del cliente tipo 2 (mejora en sesión).",
    TRB2 = "Respuesta eficaz del terapeuta a una CRB2.",
    ERB = "El terapeuta evoca una conducta clínicamente relevante del cliente.",
    O1 = "Código FAPRS O1; consulte el manual de codificación original.",
    RO1 = "Respuesta del terapeuta al relato de una CRB1 fuera de sesión.",
    O2 = "Código FAPRS O2; consulte el manual de codificación original.",
    RO2 = "Respuesta del terapeuta al relato de una CRB2 fuera de sesión.",
    CPR = "Código FAPRS CPR; consulte el manual de codificación original.",
    TPR = "Código FAPRS TPR; consulte el manual de codificación original.",
    IN = "Respuesta generalmente ineficaz del terapeuta."
  )
  defs <- unname(definitions[codes])
  missing_defs <- is.na(defs) | !nzchar(defs)
  defs[missing_defs] <- paste0("Código FAPRS ", codes[missing_defs], "; consulte el manual de codificación enlazado.")
  book <- normalize_book(data.frame(code = codes, definition = defs,
                                    dimension = "", exclusive = FALSE,
                                    exhaustive = FALSE, stringsAsFactors = FALSE))

  sheets <- readxl::excel_sheets(path)
  sequence_sheets <- setdiff(sheets, "CODE BOOK")
  if (!length(sequence_sheets)) stop("OSF no contiene hojas de secuencias.")
  events <- list()
  metadata <- list()
  citation <- paste0(
    "Muñoz-Martínez, A. M., Stanton, C. E., Ta, J. D., Molaie, A. M., & Follette, W. C. (2022). ",
    "Linking process to outcome in Functional Analytic Psychotherapy: Evaluating the behavioral mechanism of change of a process-based therapy. ",
    "Journal of Contextual Behavioral Science, 24, 102–111. https://doi.org/10.1016/j.jcbs.2022.04.001"
  )
  data_url <- "https://osf.io/rw26b/"
  for (sheet in sequence_sheets) {
    x <- readxl::read_excel(path, sheet = sheet, col_types = "text")
    participant <- sub(" CODE SEQUENCE$", "", sheet)
    for (session in names(x)) {
      raw <- trimws(as.character(x[[session]]))
      keep <- !is.na(raw) & nzchar(raw)
      if (!any(keep)) next
      value <- suppressWarnings(as.integer(raw[keep]))
      if (anyNA(value) || any(!value %in% numbers))
        stop("Una secuencia OSF contiene códigos que no aparecen en el libro de códigos.")
      unit <- which(keep)
      sequence <- paste(participant, session, sep = "_")
      event <- data.frame(sequence = sequence, unit = unit, text = "", stringsAsFactors = FALSE)
      for (i in seq_along(codes)) event[[codes[i]]] <- as.integer(value == numbers[i])
      events[[length(events) + 1L]] <- event
      metadata[[length(metadata) + 1L]] <- data.frame(
        sequence = sequence,
        field = c("Referencia bibliográfica", "Datos originales", "Unidad y cobertura"),
        value = c(citation, data_url, paste0(participant, " / ", session,
          "; secuencia de códigos FAPRS; transcripción de la sesión no incluida")),
        stringsAsFactors = FALSE
      )
    }
  }
  if (!length(events)) stop("OSF no contiene secuencias utilizables.")
  d <- do.call(rbind, events)
  rownames(d) <- NULL
  d <- validate_events(d, book$code)
  check_dimensions(d, book)
  list(events = d, book = book, metadata = do.call(rbind, metadata),
       result = NULL, settings = NULL, agreement = NULL)
}

# Build a complete PolarQUAL project from cited, openly released event data.
article_library_project <- function(events, book, metadata) {
  book <- normalize_book(book)
  events <- validate_events(events, book$code)
  check_dimensions(events, book)
  metadata <- validate_interview_metadata(metadata, events)
  list(events = events, book = book, metadata = metadata,
       result = NULL, settings = NULL, agreement = NULL)
}

article_metadata <- function(sequences, reference, source, license, scope) {
  fields <- c("Referencia bibliográfica", "Datos y licencia", "Alcance del ejemplo")
  do.call(rbind, lapply(sequences, function(s) data.frame(
    sequence = s, field = fields,
    value = c(reference, paste0(source, " | ", license), scope),
    stringsAsFactors = FALSE
  )))
}

events_from_sequences <- function(sequences, codes, texts = NULL) {
  rows <- lapply(names(sequences), function(s) {
    labels <- sequences[[s]]
    d <- data.frame(sequence = s, unit = seq_along(labels),
                    text = if (is.null(texts)) rep("", length(labels)) else texts[[s]],
                    stringsAsFactors = FALSE)
    for (code in codes) d[[code]] <- as.integer(labels == code)
    d
  })
  d <- do.call(rbind, rows)
  rownames(d) <- NULL
  d
}

load_fias_chinese_article_example <- function() {
  source_file <- file.path("examples", "fias_chinese_sequence.csv")
  if (!file.exists(source_file)) stop("Falta la secuencia FIAS incluida con PolarQUAL.")
  x <- read.csv(source_file, stringsAsFactors = FALSE, colClasses = c("character", "numeric", "integer"))
  if (nrow(x) != 900L || any(!x$code %in% 1:10))
    stop("La secuencia FIAS del artículo está incompleta o tiene códigos no válidos.")
  defs <- c(
    "Acepta sentimientos", "Anima o elogia", "Acepta o utiliza ideas del alumnado",
    "Formula preguntas", "Expone o explica", "Da instrucciones", "Critica o justifica autoridad",
    "Respuesta del alumnado", "Intervención iniciada por estudiantes", "Silencio o confusión"
  )
  book <- data.frame(code = paste0("FIAS", 1:10), definition = defs,
                     dimension = "FIAS", exclusive = TRUE, exhaustive = TRUE,
                     stringsAsFactors = FALSE)
  seqs <- list(fias_chinese = paste0("FIAS", x$code))
  events <- events_from_sequences(seqs, book$code)
  reference <- paste0(
    "Guo, X., Yang, W., & Guo, Y. (2025). Analyzing Teacher–Student Verbal Interaction in Elementary Chinese Comprehensive Class: ",
    "Insights from Flanders Interaction Analysis System. Behavioral Sciences, 15(4), 429. ",
    "https://doi.org/10.3390/behavsci15040429"
  )
  metadata <- article_metadata("fias_chinese", reference,
    "Table 2 of the article (900 observations at 3-second intervals)",
    "CC BY 4.0", "La secuencia del artículo permite comprobar los 899 pares de la matriz publicada; no se incluyen transcripciones.")
  article_library_project(events, book, metadata)
}

load_mathdial_article_example <- function() {
  urls <- c(
    "https://raw.githubusercontent.com/eth-nlped/mathdial/main/data/test.csv"
  )
  path <- tempfile(fileext = ".csv")
  on.exit(unlink(path), add = TRUE)
  utils::download.file(urls[[1]], path, mode = "wb", quiet = TRUE, method = "auto")
  x <- utils::read.csv(path, stringsAsFactors = FALSE, check.names = FALSE,
                       encoding = "UTF-8")
  if (!all(c("qid", "scenario", "conversation") %in% names(x)))
    stop("El archivo de MathDial no tiene las columnas esperadas.")
  codes <- c("M_teacher_focus", "M_teacher_telling", "M_teacher_generic",
             "M_teacher_other", "M_student_turn")
  book <- data.frame(code = codes,
    definition = c("Tutor: movimiento focus anotado en el conjunto original.",
                   "Tutor: movimiento telling anotado en el conjunto original.",
                   "Tutor: movimiento generic anotado en el conjunto original.",
                   "Tutor: otro movimiento anotado en el conjunto original.",
                   "Intervención de estudiante simulado."),
    dimension = "MathDial", exclusive = TRUE, exhaustive = TRUE,
    stringsAsFactors = FALSE)
  sequences <- list(); texts <- list()
  for (i in seq_len(nrow(x))) {
    parts <- strsplit(x$conversation[i], "|EOM|", fixed = TRUE)[[1]]
    labels <- character(); utterances <- character()
    for (part in parts) {
      part <- trimws(part)
      if (!nzchar(part)) next
      m <- regexec("^(Teacher|Student):(?:\\s*\\(([^)]*)\\))?\\s*(.*)$", part, perl = TRUE)
      hit <- regmatches(part, m)[[1]]
      if (length(hit) < 4L) next
      role <- hit[2]; action <- tolower(trimws(hit[3])); utterance <- trimws(hit[4])
      code <- if (role == "Student") "M_student_turn" else {
        candidate <- paste0("M_teacher_", action)
        if (candidate %in% codes) candidate else "M_teacher_other"
      }
      labels <- c(labels, code)
      utterances <- c(utterances, paste0(role, if (nzchar(action)) paste0(" [", action, "]") else "", ": ", utterance))
    }
    if (!length(labels)) next
    name <- sprintf("mathdial_test_%04d", i)
    sequences[[name]] <- labels
    texts[[name]] <- utterances
  }
  if (!length(sequences)) stop("No se encontraron turnos de diálogo en MathDial.")
  events <- events_from_sequences(sequences, codes, texts)
  reference <- paste0(
    "Macina, J., Daheim, N., Chowdhury, S., Sinha, T., Kapur, M., Gurevych, I., & Sachan, M. (2023). ",
    "MathDial: A Dialogue Tutoring Dataset with Rich Pedagogical Properties Grounded in Math Reasoning Problems. ",
    "Findings of EMNLP 2023, 5602–5621. https://doi.org/10.18653/v1/2023.findings-emnlp.372"
  )
  metadata <- article_metadata(names(sequences), reference,
    "Conjunto de prueba público del repositorio MathDial (test.csv)",
    "CC BY 4.0", "Reanálisis secuencial de turnos; alumnado simulado por un modelo de lenguaje. El artículo evalúa un conjunto de diálogo y no informa este análisis de retardos.")
  article_library_project(events, book, metadata)
}

load_talkmoves_article_example <- function() {
  url <- "https://raw.githubusercontent.com/SumnerLab/TalkMoves/main/data/test_data_63.xlsx"
  path <- tempfile(fileext = ".xlsx")
  on.exit(unlink(path), add = TRUE)
  utils::download.file(url, path, mode = "wb", quiet = TRUE, method = "auto")
  x <- suppressMessages(as.data.frame(
    readxl::read_excel(path, sheet = 1, .name_repair = "unique"),
    stringsAsFactors = FALSE
  ))
  required <- c("Speaker", "Sentence", "Tag", "StudentTag", "Transcript")
  if (!all(required %in% names(x))) stop("El archivo de TalkMoves no tiene las columnas esperadas.")
  teacher_moves <- c("None", "Keeping Everyone Together", "Getting Students to Relate",
                     "Restating", "Revoicing", "Pressing for Accuracy", "Pressing for Reasoning")
  student_moves <- c("None", "Relating to Another Student", "Asking for More Information",
                     "Making a Claim", "Providing Evidence or Reasoning")
  codes <- c(paste0("TM_T", 0:6), paste0("TM_S", 0:4))
  defs <- c(paste0("Intervención docente: ", teacher_moves),
            paste0("Intervención del alumnado: ", student_moves))
  book <- data.frame(code = codes, definition = defs,
                     dimension = "TalkMoves", exclusive = TRUE, exhaustive = TRUE,
                     stringsAsFactors = FALSE)
  valid <- !is.na(x$Speaker) & x$Speaker %in% c("T", "S") & !is.na(x$Sentence)
  x <- x[valid, , drop = FALSE]
  transcripts <- unique(as.character(x$Transcript))
  sequences <- list(); texts <- list()
  for (i in seq_along(transcripts)) {
    z <- x[as.character(x$Transcript) == transcripts[i], , drop = FALSE]
    speaker <- as.character(z$Speaker)
    tag <- ifelse(speaker == "T", as.character(z$Tag), as.character(z$StudentTag))
    tag[is.na(tag) | !grepl("^[0-6]$", tag)] <- "0"
    tag[speaker == "S" & !tag %in% as.character(0:4)] <- "0"
    labels <- ifelse(speaker == "T", paste0("TM_T", tag), paste0("TM_S", tag))
    name <- sprintf("talkmoves_test_%03d", i)
    sequences[[name]] <- labels
    texts[[name]] <- as.character(z$Sentence)
  }
  if (!length(sequences)) stop("No se encontraron entrevistas/clases en TalkMoves.")
  events <- events_from_sequences(sequences, codes, texts)
  reference <- paste0(
    "Suresh, A., Jacobs, J., Harty, C., Perkoff, M., Martin, J. H., & Sumner, T. (2022). ",
    "The TalkMoves Dataset: K-12 Mathematics Lesson Transcripts Annotated for Teacher and Student Discursive Moves. ",
    "LREC 2022, 4654–4662. https://aclanthology.org/2022.lrec-1.497/"
  )
  metadata <- article_metadata(names(sequences), reference,
    "test_data_63.xlsx del repositorio TalkMoves",
    "CC BY-NC-SA 4.0", "Subconjunto de 63 clases con etiquetas secuenciales por oración. Ejemplo para reanálisis de transiciones, no reproducción de las métricas de clasificación del artículo.")
  article_library_project(events, book, metadata)
}

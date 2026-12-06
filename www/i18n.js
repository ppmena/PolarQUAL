// SPDX-License-Identifier: GPL-3.0-or-later
// PolarQUAL interface localization. User-entered text and table values are never translated.
(() => {
  const dictionary = {
  "Proyecto": "Project",
  "Entrevista": "Interview",
  "Corpus": "Corpus",
  "Resumen": "Overview",
  "Categorías": "Categories",
  "Codificacion": "Coding",
  "Codificación": "Coding",
  "Analisis": "Analysis",
  "Análisis": "Analysis",
  "Acuerdo": "Agreement",
  "Ayuda": "Help",
  "Nuevo proyecto": "New project",
  "Abrir proyecto…": "Open project…",
  "Guardar proyecto .pq…": "Save project .pq…",
  "Opciones…": "Options…",
  "Versión de PolarQUAL: 0.4.4-dev": "PolarQUAL version: 0.4.4-dev",
  "Opciones": "Options",
  "Idioma": "Language",
  "El idioma se recuerda en este navegador.": "The language is remembered in this browser.",
  "Biblioteca": "Library",
  "Cargar ejemplo breve": "Load short example",
  "Cargar ejemplo completo": "Load complete example",
  "Cargar estudio FAP (OSF)": "Load FAP study (OSF)",
  "Cargar artículo FIAS (900 observaciones)": "Load FIAS article (900 observations)",
  "Cargar MathDial (artículo)": "Load MathDial (article)",
  "Cargar TalkMoves (63 clases)": "Load TalkMoves (63 lessons)",
  "Secuencias FAPRS cargadas desde OSF. Revise las cabeceras, configure retardos y ejecute el análisis.": "FAPRS sequences loaded from OSF. Review the headers, set the lags, and run the analysis.",
  "Secuencia FIAS publicada cargada: 900 observaciones y 899 pares.": "Published FIAS sequence loaded: 900 observations and 899 pairs.",
  "Conjunto de prueba MathDial cargado para reanálisis de turnos.": "MathDial test split loaded for turn-sequence reanalysis.",
  "Subconjunto TalkMoves cargado: 63 clases para reanálisis secuencial.": "TalkMoves subset loaded: 63 lessons for sequential reanalysis.",
  "Ayuda general": "General help",
  "Código fuente y documentación en GitHub": "Source code and documentation on GitHub",
  "PolarQUAL se distribuye bajo GNU GPL versión 3 o posterior. Puedes usarlo, estudiarlo, modificarlo y distribuirlo, incluso comercialmente, conforme a sus condiciones. La autoría se conserva y las versiones derivadas distribuidas deben mantener una licencia compatible y ofrecer el código fuente.": "PolarQUAL is licensed under GNU GPL version 3 or later. You may use, study, modify and distribute it, including commercially, under its terms. Authorship is retained and distributed modified versions must use a compatible license and provide source code.",
  "Consultar la licencia completa": "Read the full license",
  "Cerrar": "Close",
  "Cancelar": "Cancel",
  "Sustituir": "Replace",
  "Crear proyecto vacio": "Create empty project",
  "Versión 0.4.3 experimental: validación metodológica completa pendiente. GPL-3.0 o posterior; sin garantía.": "Experimental version 0.4.3: full methodological validation is pending. GPL-3.0 or later; no warranty.",
  "Versión 0.4.4 en desarrollo: validación metodológica completa pendiente. GPL-3.0 o posterior; sin garantía.": "Development version 0.4.4: full methodological validation is pending. GPL-3.0 or later; no warranty.",
  "Proyecto actual": "Current project",
  "Utilice Proyecto para crear, abrir o guardar un archivo .pq. La biblioteca de ejemplos está en Proyecto.": "Use Project to create, open or save a .pq file. The examples library is under Project.",
  "Continúe en Entrevista, Categorías, Codificación o Análisis mediante la barra superior.": "Continue with Interview, Categories, Coding or Analysis using the top bar.",
  "El archivo de proyecto incluye los datos disponibles y no está cifrado.": "The project file contains the available data and is not encrypted.",
  "Ayuda de esta vista": "Help for this view",
  "Ayuda de entrevistas": "Interview help",
  "Entrevistas TXT, MD o DOCX": "TXT, MD or DOCX interviews",
  "TXT y MD: texto UTF-8, una unidad por línea. DOCX: una unidad por párrafo, sin tablas. Puede seleccionar varios archivos.": "TXT and MD: UTF-8 text, one unit per line. DOCX: one unit per paragraph, without tables. You may select multiple files.",
  "TXT y MD admiten una cabecera opcional; consulte Ayuda de entrevistas para ver el formato y un ejemplo.": "TXT and MD support an optional header; see Interview help for its format and an example.",
  "Los archivos se añaden al corpus. Cada línea no vacía es una unidad.": "Files are added to the corpus. Each non-empty line is a unit.",
  "Añadir texto manualmente": "Add text manually",
  "Identificador": "Identifier",
  "Texto: una unidad por linea": "Text: one unit per line",
  "Agregar entrevista": "Add interview",
  "Datos de la entrevista": "Interview details",
  "Cabecera: un campo por línea (Campo: valor)": "Header: one field per line (Field: value)",
  "Guardar cabecera": "Save header",
  "Estos datos se guardan en el proyecto; no son unidades de análisis.": "These details are saved in the project; they are not analysis units.",
  "Editar texto de la entrevista": "Edit interview text",
  "Entrevista que desea editar": "Interview to edit",
  "Formato de entrevista": "Interview format",
  "Descargar entrevista": "Download interview",
  "Descarga solo la entrevista seleccionada y su cabecera, sin categorías ni resultados.": "Downloads only the selected interview and its header, without categories or results.",
  "Seleccione una entrevista para descargar.": "Select an interview to download.",
  "El TXT requiere unidades no vacías sin saltos de línea. Corrija las unidades antes de exportar.": "TXT requires non-empty units without line breaks. Correct the units before exporting.",
  "La numeración de unidades no se puede exportar a TXT.": "The unit numbering cannot be exported to TXT.",
  "Seleccione una entrevista en Editar texto de la entrevista y descárguela en TXT o MD para exportar su texto y cabecera sin codificaciones. Cada unidad debe ser no vacía y ocupar una sola línea; si contiene saltos de línea, corríjala antes de exportar.": "Select an interview under Edit interview text and download it as TXT or MD to export its text and header without coding. Each unit must be non-empty and occupy a single line; correct any line breaks before exporting.",
  "Unidad que desea editar": "Unit to edit",
  "Texto de la unidad": "Unit text",
  "Guardar texto": "Save text",
  "Al modificar una unidad, sus códigos se dejan sin revisar y los resultados se invalidan. Las demás unidades y la cabecera se conservan.": "Editing a unit marks its codes as unreviewed and invalidates results. Other units and the header are preserved.",
  "En Editar texto de la entrevista, seleccione una unidad, corrija el fragmento y pulse Guardar texto. Si ya estaba codificada, confirme que desea revisarla de nuevo.": "Under Edit interview text, select a unit, correct the excerpt and click Save text. If it was already coded, confirm that you want to review it again.",
  "Revisar la codificación": "Review coding",
  "Al guardar, los códigos de esta unidad quedarán sin revisar y se borrarán los resultados calculados. Las demás unidades no cambian.": "Saving marks this unit's codes as unreviewed and clears calculated results. Other units remain unchanged.",
  "Guardar y revisar": "Save and review",
  "Texto actualizado. Guarde el proyecto .pq para conservarlo.": "Text updated. Save the .pq project to keep it.",
  "El texto no ha cambiado.": "The text has not changed.",
  "El texto de la unidad no puede estar vacío.": "The unit text cannot be empty.",
  "Seleccione una unidad válida para editar.": "Select a valid unit to edit.",
  "La unidad cambió mientras se editaba. Vuelva a seleccionarla y revise el texto.": "The unit changed while it was being edited. Select it again and review the text.",
  "Entrevistas y unidades": "Interviews and units",
  "Vista previa del texto de hasta 100 unidades.": "Text preview for up to 100 units.",
  "Ayuda de categorías": "Category help",
  "Importar libro de códigos Markdown (.md)": "Import Markdown codebook (.md)",
  "Archivo MD: lista CÓDIGO | definición o tabla con columnas Código y Definición. Consulte la ayuda para ver ejemplos.": "MD file: a CODE | definition list or a table with Code and Definition columns. See help for examples.",
  "Formato de categorías": "Category format",
  "Descargar categorías": "Download categories",
  "Descarga el libro aplicado, sin entrevistas ni codificaciones.": "Downloads the applied codebook without interviews or coding.",
  "Código | definición [| dimensión | exclusividad 0/1 | exhaustividad 0/1]": "Code | definition [| dimension | exclusivity 0/1 | exhaustiveness 0/1]",
  "Aplicar categorías": "Apply categories",
  "Una categoría por línea; las dimensiones y restricciones son opcionales.": "One category per line; dimensions and constraints are optional.",
  "Libro de categorías": "Codebook",
  "Importe un libro Markdown o edite la lista y pulse Aplicar categorías.": "Import a Markdown codebook or edit the list and click Apply categories.",
  "Ayuda de codificación": "Coding help",
  "Unidad: seleccione el fragmento": "Unit: select the excerpt",
  "← Anterior": "← Previous",
  "Siguiente →": "Next →",
  "Categorías presentes": "Categories present",
  "Confirmar codificación completa": "Confirm complete coding",
  "Marcar unidad sin revisar": "Mark unit as unreviewed",
  "Confirme para guardar las categorías seleccionadas y marcar las demás como ausentes. Sin revisar = NA.": "Confirm to save selected categories and mark the others as absent. Unreviewed = NA.",
  "Importar matriz ya codificada (CSV o XLSX)": "Import a coded matrix (CSV or XLSX)",
  "Columnas: sequence, unit, text (opcional) y una por código aplicado, con valores 0, 1 o NA. En XLSX se usa la primera hoja.": "Columns: sequence, unit, text (optional) and one per applied code, with values 0, 1 or NA. XLSX uses the first sheet.",
  "Formato de codificación": "Coding format",
  "Descargar codificación": "Download coding",
  "CSV se puede volver a importar. TXT contiene datos separados por comas; MD es una tabla de consulta y no se puede importar como matriz.": "CSV can be imported again. TXT contains comma-separated data; MD is a table for reading and cannot be imported as a matrix.",
  "La matriz sustituye el corpus actual; aplique antes las categorías.": "The matrix replaces the current corpus; apply the categories first.",
  "Descargar matriz CSV": "Download CSV matrix",
  "Fragmento seleccionado": "Selected excerpt",
  "Seleccione una entrevista y una unidad; el texto cambia automáticamente.": "Select an interview and a unit; the text updates automatically.",
  "Estado de codificación": "Coding status",
  "Ayuda de análisis": "Analysis help",
  "Antes de calcular": "Before calculating",
  "Calculando el análisis… Puede tardar unos momentos.": "Calculating the analysis… This may take a few moments.",
  "Importe entrevistas y aplique un libro de categorías.": "Import interviews and apply a codebook.",
  "Revise y confirme todas las unidades en Codificación.": "Review and confirm all units in Coding.",
  "Seleccione los retardos y el umbral; revise la matriz.": "Choose lags and threshold; review the matrix.",
  "Acepte el aviso experimental y pulse Calcular.": "Accept the experimental notice and click Calculate.",
  "Retardos por direccion": "Lags per direction",
  "Retardos por dirección": "Lags per direction",
  "Umbral vectorial convencional": "Conventional vector threshold",
  "Acepto que el motor es experimental y he revisado la matriz": "I acknowledge that the engine is experimental and I have reviewed the matrix",
  "Calcular": "Calculate",
  "Categoria focal": "Focal category",
  "Categoría focal": "Focal category",
  "Matriz": "Matrix",
  "Matrices": "Matrices",
  "Matrices que desea ver": "Matrices to display",
  "El cálculo genera todas las matrices; elija cuáles mostrar.": "The calculation generates all matrices; choose which ones to display.",
  "Seleccione al menos una matriz para mostrarla.": "Select at least one matrix to display.",
  "Exportar resultados ZIP": "Export results ZIP",
  "El ZIP incluye todas las matrices, vectores, retardos, gráficos PNG, categorías, matriz codificada y configuración del análisis. No incluye los textos de las entrevistas; para guardar también entrevistas y cabeceras, utilice el proyecto .pq.": "The ZIP includes all matrices, vectors, lags, PNG charts, categories, coded matrix and analysis settings. It does not include interview text; use the .pq project to also save interviews and headers.",
  "Preparación del análisis": "Analysis readiness",
  "Resultados": "Results",
  "Vectores": "Vectors",
  "Retardos": "Lags",
  "Recuperar fragmentos": "Retrieve excerpts",
  "Categoría condicionada": "Target category",
  "Retardo": "Lag",
  "Exportar fragmentos CSV": "Export excerpts CSV",
  "Ayuda de acuerdo": "Agreement help",
  "Matriz codificador A": "Coder A matrix",
  "Matriz codificador B": "Coder B matrix",
  "Calcular kappa por codigo": "Calculate kappa by code",
  "Calcular kappa por código": "Calculate kappa by code",
  "CSV con sequence, unit y categorias binarias. Se exige coincidencia exacta de unidades.": "CSV with sequence, unit and binary categories. The units must match exactly.",
  "PolarQUAL organiza entrevistas y categorías para revisar y analizar secuencias.": "PolarQUAL organizes interviews and categories to review and analyze sequences.",
  "En Proyecto, cree o abra un .pq; en Biblioteca puede probar datos sintéticos.": "Under Project, create or open a .pq file; Library contains synthetic examples.",
  "En Entrevista → Corpus, añada entrevistas y complete sus cabeceras.": "Under Interview → Corpus, add interviews and complete their headers.",
  "En Categorías, importe o defina el libro de códigos.": "Under Categories, import or define a codebook.",
  "En Codificación, revise cada unidad y confirme sus categorías.": "Under Coding, review each unit and confirm its categories.",
  "En Análisis, complete los pasos indicados y calcule.": "Under Analysis, complete the listed steps and calculate.",
  "Guarde el .pq con frecuencia. Contiene texto, cabeceras y resultados disponibles sin cifrar.": "Save the .pq file often. It contains text, headers and available results without encryption.",
  "El motor es experimental: sus resultados requieren revisión metodológica.": "The engine is experimental: its results require methodological review.",
  "Ayuda: resumen": "Help: overview",
  "El resumen muestra el número de entrevistas, unidades y categorías y si hay un análisis disponible.": "The overview shows the number of interviews, units and categories and whether analysis results are available.",
  "El menú Proyecto permite crear, abrir y guardar proyectos y acceder a los ejemplos.": "The Project menu lets you create, open and save projects and access examples.",
  "Ayuda: entrevistas": "Help: interviews",
  "Añada archivos TXT, MD o DOCX, o escriba una entrevista manualmente con un identificador único.": "Add TXT, MD or DOCX files, or enter an interview manually with a unique identifier.",
  "TXT y MD: guarde el texto en UTF-8 y escriba una unidad por línea. Las líneas vacías no se importan, pero dejan huecos en la numeración que afectan a los retardos.": "TXT and MD: save the text as UTF-8 and put one unit per line. Blank lines are not imported, but leave gaps in numbering that affect lags.",
  "MD: se importa como texto; su sintaxis Markdown no se interpreta. Prepare cada unidad en una sola línea.": "MD: the file is imported as text; Markdown syntax is not interpreted. Put each unit on a single line.",
  "DOCX: cada párrafo no vacío es una unidad. Utilice un documento sencillo sin tablas ni otros elementos no admitidos; conviértalo a TXT si se rechaza.": "DOCX: each non-empty paragraph is a unit. Use a simple document without tables or other unsupported elements; convert it to TXT if it is rejected.",
  "Cada archivo es una entrevista independiente y su nombre sin extensión se usa como identificador. Use nombres distintos y mantenga el orden original.": "Each file is a separate interview and its filename without the extension is used as the identifier. Use distinct names and retain the original order.",
  "Cabecera opcional para TXT y MD: colóquela al comienzo entre dos líneas con --- y escriba un campo por línea con el formato Campo: valor. La cabecera no se convierte en unidades; no se reconoce en DOCX.": "Optional header for TXT and MD: place it at the beginning between two --- lines and put one field per line in the format Field: value. The header does not become analysis units and is not recognized in DOCX.",
  "Ejemplo de archivo TXT o MD:": "Example TXT or MD file:",
  "---\nEntrevistado: P01\nEntrevistador: Ana\nFecha: 2026-01-02\n---\n\nMe preocupa no llegar a tiempo.\nMi hermana me ayuda a organizarme.": "---\nInterviewee: P01\nInterviewer: Ana\nDate: 2026-01-02\n---\n\nI am worried about arriving late.\nMy sister helps me get organized.",
  "En este ejemplo se importan dos unidades. Los nombres de los campos son personalizables y se guardan en el proyecto .pq.": "In this example, two units are imported. Field names can be customized and are saved in the .pq project.",
  "En TXT y MD cada línea no vacía es una unidad; una cabecera inicial entre líneas --- puede contener campos como Entrevistado y Fecha.": "In TXT and MD files each non-empty line is a unit; an initial header between --- lines can contain fields such as Interviewee and Date.",
  "Seleccione una entrevista para revisar su cabecera y pulse Guardar cabecera. La tabla muestra únicamente identificador, unidad y texto.": "Select an interview to review its header and click Save header. The table shows only identifier, unit and text.",
  "Ayuda: categorías": "Help: categories",
  "Importe un libro Markdown o escriba una categoría por línea con el formato CÓDIGO | definición y pulse Aplicar categorías.": "Import a Markdown codebook or enter one category per line in CODE | definition format and click Apply categories.",
  "El archivo MD puede contener una lista o una tabla Markdown. Ejemplo de lista:": "The MD file can contain a list or a Markdown table. List example:",
  "- ANS | Expresión de ansiedad\n- APO | Referencia a apoyo social": "- ANS | Expression of anxiety\n- APO | Reference to social support",
  "Ejemplo de tabla Markdown:": "Example Markdown table:",
  "| Código | Definición |\n| --- | --- |\n| ANS | Expresión de ansiedad |\n| APO | Referencia a apoyo social |": "| Code | Definition |\n| --- | --- |\n| ANS | Expression of anxiety |\n| APO | Reference to social support |",
  "Los códigos deben ser únicos, comenzar por una letra ASCII y contener solo letras, números o guiones bajos. Las definiciones no admiten barras verticales ni saltos de línea.": "Codes must be unique, start with an ASCII letter and contain only letters, numbers or underscores. Definitions cannot contain vertical bars or line breaks.",
  "Si usa dimensiones, incluya también Exclusividad y Exhaustividad: 1 activa la regla y 0 la desactiva. El libro define categorías, pero no codifica entrevistas.": "If you use dimensions, also include Exclusivity and Exhaustivity: 1 enables the rule and 0 disables it. The codebook defines categories but does not code interviews.",
  "Descargar categorías exporta el libro aplicado en MD o TXT, con sus definiciones y reglas, sin datos de entrevistas. Para volver a importarlo como archivo, elija MD.": "Download categories exports the applied codebook as MD or TXT, including definitions and rules but no interview data. Choose MD to import it again as a file.",
  "Las dimensiones y sus reglas son opcionales. Añadir categorías crea valores sin revisar en las unidades existentes.": "Dimensions and their rules are optional. Adding categories creates unreviewed values in existing units.",
  "Ayuda: codificación": "Help: coding",
  "Seleccione una entrevista y una unidad. Lea el fragmento, marque las categorías presentes y confirme la codificación completa.": "Select an interview and a unit. Read the excerpt, check the categories present and confirm complete coding.",
  "Confirmar establece 1 para las categorías marcadas y 0 para las demás; Marcar unidad sin revisar restaura los valores desconocidos.": "Confirm assigns 1 to checked categories and 0 to the others; Mark unit as unreviewed restores unknown values.",
  "También puede importar una matriz CSV o XLSX ya codificada o descargarla como CSV.": "You can also import an already coded CSV or XLSX matrix or download it as CSV.",
  "Antes de importar, aplique el libro de categorías. El CSV debe usar UTF-8 y comas; el XLSX se lee de la primera hoja. Ejemplo con categorías ANS y APO:": "Before importing, apply the codebook. CSV must use UTF-8 and commas; XLSX is read from the first sheet. Example with ANS and APO categories:",
  "sequence,unit,text,ANS,APO\nE01,1,Me preocupa llegar tarde,1,0\nE01,2,Mi hermana me ayuda,0,1": "sequence,unit,text,ANS,APO\nE01,1,I worry about being late,1,0\nE01,2,My sister helps me,0,1",
  "sequence identifica la entrevista y unit es un entero positivo. text es opcional; cada categoría aplicada necesita su columna exacta. Use 1 para presencia, 0 para ausencia y NA para sin revisar.": "sequence identifies the interview and unit is a positive integer. text is optional; each applied category needs its exact column. Use 1 for presence, 0 for absence and NA for unreviewed.",
  "La importación sustituye el corpus actual tras confirmarlo. Guarde antes el proyecto para conservar entrevistas, cabeceras y resultados. Descargar codificación exporta unidades, textos y códigos, pero no cabeceras ni resultados. CSV se puede importar de nuevo; TXT contiene datos separados por comas y MD es una tabla de consulta.": "Import replaces the current corpus after confirmation. Save the project first to retain interviews, headers and results. Download coding exports units, text and codes but not headers or results. CSV can be imported again; TXT contains comma-separated data and MD is a table for reading.",
  "Ayuda: análisis": "Help: analysis",
  "Antes de calcular, revise la lista de unidades pendientes y complételas en Codificación. Configure retardos y umbral, revise la matriz y acepte el aviso experimental.": "Before calculating, review the list of pending units and complete them in Coding. Set lags and threshold, review the matrix and accept the experimental notice.",
  "Las unidades sin revisar no se eliminan automáticamente. Al cambiar la codificación o los parámetros debe calcularse el análisis de nuevo.": "Unreviewed units are not automatically removed. Changing coding or parameters requires recalculation.",
  "Los vectores, matrices y fragmentos permiten explorar resultados; el motor aún no cuenta con validación metodológica completa.": "Vectors, matrices and excerpts help explore results; the engine has not yet been fully validated methodologically.",
  "Ayuda: acuerdo": "Help: agreement",
  "Cargue dos matrices CSV con identificadores de entrevista, unidad y categorías binarias iguales para ambos codificadores.": "Load two CSV matrices with matching interview identifiers, units and binary categories for both coders.",
  "Pulse Calcular kappa por código para obtener el número de unidades, el acuerdo y el kappa de cada categoría.": "Click Calculate kappa by code to obtain the number of units, agreement and kappa for each category.",
  "Añada entrevistas en Corpus o cargue un proyecto desde el menú Proyecto.": "Add interviews in Corpus or open a project from the Project menu.",
  "Importe o aplique categorías en la pestaña Categorías antes de codificar.": "Import or apply categories on the Categories tab before coding.",
  "El análisis admite hasta 50 categorías en esta versión.": "This version supports up to 50 categories for analysis.",
  "En Codificación, seleccione cada entrevista y unidad de la lista, revise sus categorías y confirme la codificación. El análisis se activará cuando no queden valores sin revisar.": "In Coding, select each listed interview and unit, review its categories and confirm the coding. Analysis becomes available when no values remain unreviewed.",
  "Las unidades no se excluyen automáticamente: omitirlas puede alterar el orden y los retardos.": "Units are not automatically excluded: omitting them can change the order and lags.",
  "La codificación está completa. Revise la matriz, configure los parámetros y marque la casilla de aceptación para calcular.": "Coding is complete. Review the matrix, set the parameters and check the acknowledgment box to calculate.",
  "La codificación está completa. Pulse Calcular para iniciar el análisis.": "Coding is complete. Click Calculate to start the analysis.",
  "Sustituir el proyecto actual": "Replace the current project",
  "Esta acción sustituirá el corpus, las categorías y los resultados de la sesión. Guarde el proyecto actual antes si desea conservarlo.": "This will replace the session corpus, categories and results. Save the current project first if you want to keep it.",
  "Abrir proyecto": "Open project",
  "Seleccione un proyecto .pq": "Select a .pq project",
  "Se abrirá el proyecto seleccionado; si hay trabajo en la sesión podrá confirmar antes de sustituirlo.": "The selected project will be opened; if there is work in the session you can confirm before replacing it.",
  "Se borraran de la sesion el corpus, los codigos y los resultados actuales. Guarda el proyecto antes si deseas conservarlos.": "The current corpus, codes and results will be cleared from the session. Save the project first if you want to keep it.",
  "No se pueden eliminar categorias con codificaciones guardadas. Conservelas en el archivo Markdown o cree un proyecto nuevo.": "Categories with saved coding cannot be removed. Keep them in the Markdown file or create a new project.",
  "Identificador de entrevista duplicado": "Duplicate interview identifier",
  "Cabecera guardada en la sesión. Guarde el proyecto .pq para conservarla.": "Header saved in the session. Save the .pq project to keep it.",
  "Retardo fuera del análisis": "Lag outside the analysis",
  "Confirme la revision de la matriz y el estado experimental.": "Confirm that you have reviewed the matrix and acknowledge the experimental status.",
  "Hay unidades sin revisar. Complete la codificacion antes de calcular.": "There are unreviewed units. Complete coding before calculating.",
  "Limite de 50 categorias en esta version": "This version is limited to 50 categories.",
  "Las unidades no coinciden": "The units do not match",
  "Categorías sin revisar": "Unreviewed categories",
  "Fragmento": "Excerpt",
  "Unidad": "Unit",
  "sequence": "Interview",
  "unit": "Unit",
  "text": "Text",
  "La entrevista no contiene unidades de texto": "The interview contains no text units",
  "Las reglas requieren una dimensión identificada": "Rules require a named dimension",
  "Formato: CODIGO | definición [| dimensión | 0/1 exclusividad | 0/1 exhaustividad]": "Format: CODE | definition [| dimension | 0/1 exclusivity | 0/1 exhaustiveness]",
  "El Markdown debe contener una unica tabla de codigos": "The Markdown file must contain a single code table",
  "La tabla necesita encabezados": "The table requires headers",
  "Encabezados duplicados en la tabla": "Duplicate table headers",
  "La tabla requiere columnas Codigo y Definicion": "The table requires Code and Definition columns",
  "Incluya las tres columnas Dimension, Exclusividad y Exhaustividad": "Include all three Dimension, Exclusivity and Exhaustiveness columns",
  "La tabla no contiene categorias": "The table contains no categories",
  "Una fila tiene un numero de columnas incorrecto": "A row has the wrong number of columns",
  "No se encontraron categorias en el Markdown": "No categories were found in the Markdown file",
  "Cada categoria debe tener 2 o 5 campos": "Each category must have 2 or 5 fields",
  "Cabecera de entrevista sin cierre ---": "Interview header is missing its closing ---",
  "Cada campo de la cabecera debe tener el formato Campo: valor": "Each header field must use Field: value format",
  "Nombres de campos de cabecera vacíos o duplicados": "Header field names are empty or duplicated",
  "DOCX con tablas u otros elementos: convierta a texto y revise el orden antes de importar.": "DOCX contains tables or other elements: convert to text and review the order before importing.",
  "Formato de entrevista no admitido": "Unsupported interview format",
  "Formato de matriz no admitido": "Unsupported matrix format",
  "unit debe contener enteros positivos": "unit must contain positive integers",
  "Parametros de analisis invalidos": "Invalid analysis parameters",
  "Metodo de analisis invalido": "Invalid analysis method",
  "Los parametros no coinciden con el analisis guardado": "Parameters do not match the saved analysis",
  "Columnas de resultados invalidas": "Invalid result columns",
  "Vectores incompletos o invalidos": "Incomplete or invalid vectors",
  "Retardos incompletos o invalidos": "Incomplete or invalid lags",
  "Valores numericos invalidos": "Invalid numeric values",
  "Indicadores de resultados invalidos": "Invalid result indicators",
  "Resultados de acuerdo invalidos": "Invalid agreement results",
  "Cabeceras de entrevista invalidas": "Invalid interview headers",
  "Cabeceras de entrevista invalidas o sin entrevista correspondiente": "Invalid interview headers or headers without a matching interview",
  "Los resultados requieren corpus y categorias": "Results require a corpus and categories",
  "Faltan las cabeceras del proyecto": "Project headers are missing",
  "El analisis guardado esta incompleto": "Saved analysis is incomplete",
  "El archivo no es un proyecto PQ o SQLite compatible": "The file is not a compatible PQ or SQLite project",
  "El archivo PQ debe contener una unica base project.sqlite de hasta 100 MB": "The PQ file must contain a single project.sqlite database of up to 100 MB"
};
  const saved = new WeakMap();
  const headers = {
    sequence:['Entrevista','Interview'],unit:['Unidad','Unit'],text:['Texto','Text'],
    Entrevista:['Entrevista','Interview'],Unidad:['Unidad','Unit'],Fragmento:['Fragmento','Excerpt'],
    'Categorías sin revisar':['Categorías sin revisar','Unreviewed categories'],
    focal:['Categoría focal','Focal category'],target:['Categoría condicionada','Target category'],
    lag:['Retardo','Lag'],missing:['Sin revisar','Missing'],expected:['Esperado','Expected'],
    p_cond:['Probabilidad condicional','Conditional probability'],p_marginal:['Probabilidad marginal','Marginal probability'],
    sparse:['Frecuencias bajas','Sparse'],prospective:['Prospectivo','Prospective'],retrospective:['Retrospectivo','Retrospective'],
    radius:['Radio','Radius'],angle:['Ángulo','Angle'],quadrant:['Cuadrante','Quadrant'],above_threshold:['Supera umbral','Above threshold'],
    code:['Código','Code'],definition:['Definición','Definition'],dimension:['Dimensión','Dimension'],
    exclusive:['Exclusividad','Exclusivity'],exhaustive:['Exhaustividad','Exhaustiveness'],
    agreement:['Acuerdo','Agreement'],kappa:['Kappa','Kappa']
  };
  let language = localStorage.getItem('polarqual-language') === 'en' ? 'en' : 'es';
  let changing = false;
  let analysisBusy = false;
  function setAnalysisBusy(active) {
    analysisBusy = !!active;
    const indicator = document.querySelector('#analysis_busy');
    const button = document.querySelector('#run');
    if (indicator) indicator.hidden = !analysisBusy;
    if (button && !analysisBusy) button.disabled = false;
    if (analysisBusy) window.setTimeout(() => {
      if (analysisBusy && button) button.disabled = true;
    }, 0);
  }
  function translateDynamic(text) {
    if (dictionary[text]) return dictionary[text];
    let x = text;
    x = x.replace(/^(\d+) unidad pendiente de codificar\.$/, '$1 unit pending coding.');
    x = x.replace(/^(\d+) unidades pendientes de codificar\.$/, '$1 units pending coding.');
    x = x.replace(/^Sin entrevistas \| (\d+) categorías$/, 'No interviews | $1 categories');
    x = x.replace(/^(\d+) entrevistas \| (\d+) unidades \| (\d+) categorías \| sin análisis guardado$/, '$1 interviews | $2 units | $3 categories | no saved analysis');
    x = x.replace(/^(\d+) entrevistas \| (\d+) unidades \| (\d+) categorías \| análisis disponible$/, '$1 interviews | $2 units | $3 categories | analysis available');
    x = x.replace(/^Libro importado: (\d+) categorias$/, 'Codebook imported: $1 categories');
    x = x.replace(/^Pares focal\/condicionada: (\d+) \| Vectores no estimables: (\d+) \| Tablas con esperadas <5: (\d+) \| Umbral descriptivo: (.+)$/, 'Focal/target pairs: $1 | Non-estimable vectors: $2 | Tables with expected counts <5: $3 | Descriptive threshold: $4');
    x = x.replace(/^Dimensión (.+): regla incumplida en (.+) \/ unidad (.+)$/, 'Dimension $1: rule violated in $2 / unit $3');
    x = x.replace(/^Reglas inconsistentes en dimensión (.+)$/, 'Inconsistent rules in dimension $1');
    x = x.replace(/^Codigo no binario: (.+)$/, 'Non-binary code: $1');
    return x;
  }
  function isUserText(el) {
    return !!el.closest('textarea, input, script, style, tbody td, #fragment, .selectize-control, #present label, .shiny-input-checkboxgroup label.checkbox-inline');
  }
  function refresh(root) {
    if (changing || !root) return;
    changing = true;
    const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
    let node;
    while ((node = walker.nextNode())) {
      const el = node.parentElement;
      if (!el || isUserText(el)) continue;
      let prev = saved.get(node);
      if (!prev || node.data !== prev.rendered) prev = {raw: node.data, rendered: node.data};
      const raw = prev.raw;
      const m = raw.match(/^(\s*)([\s\S]*?)(\s*)$/);
      let rendered = language === 'en' && m ? m[1] + translateDynamic(m[2]) + m[3] : raw;
      if (m && el.closest('th') && headers[m[2]])
        rendered = m[1] + headers[m[2]][language === 'en' ? 1 : 0] + m[3];
      if (node.data !== rendered) node.data = rendered;
      saved.set(node, {raw: raw, rendered: rendered});
    }
    const header = document.querySelector('#meta_edit');
    if (header) header.placeholder = language === 'en' ? 'Interviewee: P01\nInterviewer: Researcher\nDate: 2026-01-01' : 'Entrevistado: P01\nEntrevistador: Investigador\nFecha: 2026-01-01';
    document.documentElement.lang = language;
    changing = false;
  }
  function setLanguage(value) {
    language = value === 'en' ? 'en' : 'es';
    localStorage.setItem('polarqual-language', language);
    if (window.Shiny && Shiny.setInputValue) Shiny.setInputValue('pref_language', language, {priority:'event'});
    refresh(document.body);
  }
  function init() {
    refresh(document.body);
    document.addEventListener('click',function(event){
      if (!event.target.closest('#run')) return;
      if (analysisBusy) { event.preventDefault(); event.stopImmediatePropagation(); return; }
      setAnalysisBusy(true);
    },true);
    new MutationObserver(() => refresh(document.body)).observe(document.body,{childList:true,characterData:true,subtree:true});
    $(document).on('shiny:connected',function(){
      Shiny.addCustomMessageHandler('pq-language', setLanguage);
      Shiny.addCustomMessageHandler('analysis-busy', setAnalysisBusy);
      Shiny.setInputValue('pref_language', language, {priority:'event'});
      refresh(document.body);
    });
    $(document).on('shiny:disconnected',function(){ setAnalysisBusy(false); });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded',init); else init();
})();

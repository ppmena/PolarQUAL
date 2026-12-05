# PolarQUAL

[Español](README.md) | [English](README.en.md)

**[▶ Abrir la aplicación PolarQUAL en Posit Connect Cloud](https://01a24714-a48e-4a3e-240b-40b11ae92222.share.connect.posit.cloud/)**

**Qualitative and Mixed Methods Polar Coordinate Analysis**

Software científico libre y de código abierto para organizar entrevistas transcritas, construir instrumentos de observación, codificar material discursivo y explorar relaciones secuenciales mediante coordenadas polares en R.

![Versión](https://img.shields.io/badge/versi%C3%B3n-0.4.3%20experimental-amber)
![Lenguaje](https://img.shields.io/badge/lenguaje-R-276DC3)
![Interfaz](https://img.shields.io/badge/interfaz-Shiny-008080)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0--or--later-blue)

**Versión actual:** 0.4.3 experimental · **Licencia:** GPL v3 o posterior · **Idiomas de la interfaz:** español e inglés. Consulte las [versiones publicadas](https://github.com/ppmena/PolarQUAL/releases).

La rama `main` y la aplicación publicada incluyen cambios en desarrollo para la versión 0.4.4, incluida la edición del texto de las entrevistas. La versión archivada 0.4.3 permanece disponible en su etiqueta de GitHub.

Esta versión incorpora proyectos `.pq` en formato ZIP que conservan resultados y parámetros, la creación de proyectos vacíos y la importación de libros de códigos en Markdown. Consulte el [historial de cambios](CHANGELOG.md) y el [ejemplo completo](examples/caso_completo/LEEME.md), con entrevistas, codificación y análisis guardado. El proyecto de ejemplo requiere PolarQUAL 0.4.2 o posterior: la versión 0.4.1 no admite proyectos de esquema 3.

> **Advertencia científica:** PolarQUAL es una aplicación en desarrollo. Su motor actual implementa un análisis exploratorio de pares binarios con retardos positivos y negativos, residuos ajustados y transformación vectorial. Se han ejecutado pruebas automatizadas locales, pero todavía no se ha demostrado la equivalencia numérica con HOISAN o GSEQ ni la implementación exacta de la retrospectividad genuina de Anguera. La validación externa sigue pendiente. No utilizar esta versión como software estadístico validado ni como única base de conclusiones confirmatorias.

[Abrir PolarQUAL en Posit Connect Cloud](https://01a24714-a48e-4a3e-240b-40b11ae92222.share.connect.posit.cloud/) · [Descargar código fuente ZIP](https://github.com/ppmena/PolarQUAL/archive/refs/heads/main.zip) · [Código fuente](https://github.com/ppmena/PolarQUAL) · [Metodología](docs/metodologia.md) · [Hoja de ruta](ROADMAP.md) · [Comunicar errores](https://github.com/ppmena/PolarQUAL/issues)

La aplicación en Connect Cloud es pública y procesa allí los datos que se cargan. La publicación se realiza de forma manual y no se actualiza automáticamente con los cambios de GitHub. Evite cargar datos sensibles sin una evaluación previa de privacidad.

## Índice

- [1. Presentación y objetivos](#1-presentación-y-objetivos)
- [2. Fundamentos científicos](#2-fundamentos-científicos)
- [3. Funcionalidades y estado](#3-funcionalidades-y-estado)
- [4. Instalación y ejecución](#4-instalación-y-ejecución)
- [5. Tutorial de inicio rápido](#5-tutorial-de-inicio-rápido)
- [6. Preparación e importación del corpus](#6-preparación-e-importación-del-corpus)
- [7. Instrumento de observación y categorías](#7-instrumento-de-observación-y-categorías)
- [8. Codificación y cuantitización](#8-codificación-y-cuantitización)
- [9. Control de calidad del dato](#9-control-de-calidad-del-dato)
- [10. Análisis secuencial](#10-análisis-secuencial)
- [11. Coordenadas polares](#11-coordenadas-polares)
- [12. Matrices, gráficos y recuperación del discurso](#12-matrices-gráficos-y-recuperación-del-discurso)
- [13. Proyectos y exportaciones](#13-proyectos-y-exportaciones)
- [14. Uso programático desde R](#14-uso-programático-desde-r)
- [15. Arquitectura y archivos](#15-arquitectura-y-archivos)
- [16. Pruebas y validación científica](#16-pruebas-y-validación-científica)
- [17. Limitaciones y alcance](#17-limitaciones-y-alcance)
- [18. Privacidad y reproducibilidad](#18-privacidad-y-reproducibilidad)
- [19. Resolución de problemas](#19-resolución-de-problemas)
- [20. Hoja de ruta y contribuciones](#20-hoja-de-ruta-y-contribuciones)
- [21. Cómo citar PolarQUAL](#21-cómo-citar-polarqual)
- [22. Referencias bibliográficas (APA 7)](#22-referencias-bibliográficas-apa-7)
- [23. Licencia](#23-licencia)

## 1. Presentación y objetivos

PolarQUAL nace con el objetivo de facilitar el tratamiento sistemático del material cualitativo mediante observación indirecta y métodos mixtos. Está orientado a investigadores, docentes, doctorandos y equipos que trabajan con entrevistas, grupos focales, transcripciones de conversaciones, narrativas y otros registros discursivos ordenados.

El proyecto aspira a ofrecer una alternativa abierta a las funcionalidades de análisis secuencial y coordenadas polares de HOISAN, integrando en un mismo entorno la preparación del corpus, la codificación y el retorno a los fragmentos originales. No es una reproducción del código de HOISAN ni de GSEQ, no existe afiliación con sus desarrolladores y no se presume compatibilidad estadística.

### Objetivos específicos

1. Preservar el orden del discurso y los límites de las sesiones independientes.
2. Facilitar la construcción de instrumentos de observación multidimensionales.
3. Cuantitizar los registros cualitativos en matrices reproducibles.
4. Evaluar el acuerdo entre dos codificadores sobre unidades comunes.
5. Calcular asociaciones por retardos y resumirlas mediante vectores polares.
6. Generar matrices y resultados exportables e inspeccionables.
7. Vincular las relaciones cuantitativas con las unidades discursivas que contribuyen a sus recuentos.
8. Desarrollar un motor libre, independiente de la interfaz, susceptible de auditoría científica.

## 2. Fundamentos científicos

La observación indirecta permite estudiar material textual o verbal registrado a través de procedimientos sistemáticos de segmentación, construcción de instrumentos y codificación (Anguera et al., 2018). La integración de métodos se articula como un itinerario QUAL–QUAN–QUAL (Anguera et al., 2020), sin reducir el análisis cualitativo a un mero recuento de palabras.

El análisis secuencial de Sackett (1980) y Bakeman y Quera (2011) constituye el antecedente del estudio de relaciones entre categorías ordenadas. La técnica polar combina los resultados prospectivos y retrospectivos; Anguera (1997) y Gorospe Egaña y Anguera Argilaga (2000) son referencias fundamentales para distinguir la retrospectividad genuina de la clásica. HOISAN constituye una referencia de software observacional (Hernández Mendo et al., 2012).

El Khayat et al. (2024) y Bonilla R. et al. (2024) ofrecen ejemplos especialmente pertinentes de aplicación de observación indirecta y coordenadas polares a grupos focales. Arias-Pujol y Anguera (2020) proporcionan un ejemplo clínico de integración de registros cualitativos con técnicas cuantitativas. Estos artículos orientan el diseño, pero no constituyen una validación de PolarQUAL.

~~~mermaid
flowchart TD
    A["QUAL: entrevistas y transcripciones"] --> B["Segmentación y unidades de análisis"]
    B --> C["Instrumento de observación y codificación"]
    C --> D["Control de calidad y revisión humana"]
    D --> E["QUAN: matriz binaria"]
    E --> F["Análisis de retardos y contingencias"]
    F --> G["Zsum y coordenadas polares"]
    G --> H["Matrices y mapa vectorial"]
    H --> I["QUAL: recuperación de fragmentos"]
    I --> J["Interpretación contextual e integración"]
~~~

La elección de las unidades, la definición de categorías y la interpretación dependen del diseño de investigación. Una relación entre unidades textuales no demuestra causalidad, influencia psicológica ni sucesión temporal de los acontecimientos narrados.

## 3. Funcionalidades y estado

**Implementado** significa que existe código para la funcionalidad; no equivale a pruebas superadas o a validación científica.

| Módulo | Funcionalidad | Estado en 0.4.3 |
|---|---|---|
| Corpus | Importación de TXT, Markdown y DOCX simple | Implementado y probado |
| Segmentación | Líneas y párrafos | Básica |
| Instrumento | Códigos, definiciones, dimensiones | Implementado |
| Reglas | Exclusividad y exhaustividad por dimensión | Implementado |
| Codificación | Presencia, ausencia y no revisado | Implementado |
| Cuantitización | Matriz binaria con códigos concurrentes | Implementado |
| Importación cuantitativa | CSV y primera hoja XLSX | Implementado |
| Calidad del dato | Acuerdo observado y kappa de Cohen por código | Básica |
| Análisis secuencial | Retardos positivos, negativos y cero | Experimental |
| Estadística | Contingencias, probabilidades y residuos ajustados | Experimental |
| Coordenadas polares | Zsum, radio, ángulo y cuadrantes | Experimental |
| Matrices | Todas las parejas focal-condicionada | Implementado |
| Visualización | Mapa vectorial para una focal | Implementado |
| Trazabilidad | Recuperación de pares de fragmentos por retardo | Implementado |
| Persistencia | Proyectos .pq (ZIP con instantánea SQLite) | Implementado |
| Exportación | CSV y ZIP de resultados | Implementado |
| Validación científica | Comparación con HOISAN/GSEQ | Pendiente |
| Consenso y auditoría | Historial multiusuario, versiones de codificación | Pendiente |
| Inferencia ampliada | Permutaciones, bootstrap, FDR | Pendiente |
| IA local | Sugerencias de segmentación y códigos | Pendiente |

## 4. Instalación y ejecución

### 4.1. Requisitos

- [R](https://cran.r-project.org/) instalado y actualizado; se recomienda una versión estable reciente de R 4.x. No se ha certificado una versión mínima concreta.
- [RStudio Desktop](https://posit.co/download/rstudio-desktop/) opcional; también puede utilizarse R desde terminal.
- Navegador web para la interfaz Shiny.
- Conexión a Internet durante la descarga y la instalación de dependencias. El flujo de trabajo de la aplicación no requiere una API externa ni conexión permanente.

Se pretende dar soporte a Windows, macOS y Linux. La ejecución multiplataforma aún no ha sido comprobada sistemáticamente.

### 4.2. Descargar el proyecto

**Opción A — ZIP:** descargue la [rama main](https://github.com/ppmena/PolarQUAL/archive/refs/heads/main.zip), descomprímala y conserve todas las carpetas.

**Opción B — Git:** en una terminal:

~~~bash
git clone https://github.com/ppmena/PolarQUAL.git
cd PolarQUAL
~~~

### 4.3. Instalar paquetes de R

Ejecutar en la consola de R:

~~~r
paquetes <- c("shiny", "zip", "DBI", "RSQLite", "officer", "readxl")
faltan <- setdiff(paquetes, rownames(installed.packages()))
if (length(faltan)) {
  install.packages(faltan, repos = "https://cloud.r-project.org")
}
~~~

| Paquete | Uso |
|---|---|
| shiny | Interfaz web local |
| zip | Archivo comprimido de resultados |
| DBI | Acceso a base de datos |
| RSQLite | Persistencia de proyectos SQLite |
| officer | Lectura de entrevistas Word |
| readxl | Lectura de matrices Excel |
| R base y stats/graphics/utils | Cálculos, tablas, archivos y gráficos |

En Linux pueden ser necesarias bibliotecas del sistema o herramientas de compilación de paquetes. Seguir las instrucciones de CRAN de cada dependencia si la instalación falla.

### 4.4. Iniciar la aplicación

Abra en RStudio la carpeta que contiene `app.R`, o seleccione esa carpeta como directorio de trabajo:

~~~r
getwd()
file.exists("app.R")
shiny::runApp(appDir = ".", host = "127.0.0.1", launch.browser = TRUE)
~~~

También puede ejecutarse desde una terminal situada en la raíz del proyecto:

~~~bash
Rscript -e 'shiny::runApp(".", host="127.0.0.1", launch.browser=TRUE)'
~~~

La aplicación abrirá una dirección local. No es una web pública alojada en GitHub ni un paquete instalable desde CRAN. No necesita instalar un servidor comercial.

Para detenerla, utilice Stop en RStudio o Ctrl+C en la terminal. **Guarde el proyecto antes de cerrar:** el estado en memoria no se guarda automáticamente.

## 5. Tutorial de inicio rápido

La aplicación incorpora un ejemplo sintético para conocer la interfaz y cuatro ejemplos de artículos con datos publicados: FAPRS, FIAS (900 observaciones cuya matriz de pares publicada puede comprobarse), MathDial y TalkMoves. [Consulte las referencias, licencias, alcance y limitaciones](examples/article_datasets/LEEME.md). Los datos FAPRS, MathDial y TalkMoves se descargan de sus repositorios al elegir cada ejemplo; la secuencia FIAS se incluye con su atribución. Los ejemplos MathDial y TalkMoves sirven para reanálisis secuencial, no para reproducir los análisis originales de sus artículos.

1. Abra PolarQUAL.
2. En **Proyecto → Biblioteca → Cargar ejemplo breve**. Si ya hay un corpus, confirme la sustitución. También puede abrir el ejemplo completo con sus resultados guardados.
3. Examine el libro de códigos y la matriz.
4. En **Codificación**, seleccione una entrevista y una unidad para inspeccionar el texto y sus códigos.
5. En **Análisis**, deje inicialmente cinco retardos por dirección y el umbral 1,96.
6. Lea la advertencia y confirme que ha revisado la matriz.
7. Pulse **Calcular**.
8. Seleccione ANS como categoría focal y consulte los vectores, matrices y retardos.
9. Seleccione APO como condicionada y un retardo para recuperar los pares discursivos.
10. Descargue los resultados ZIP o guarde el proyecto `.pq`.

El ejemplo está diseñado para ejercitar la interfaz, no para demostrar significación estadística ni validar la técnica.

El caso FAPRS permite comprobar el recorrido con datos publicados. Conserva cada sesión como secuencia independiente e incorpora la cita y el enlace a OSF en la cabecera de cada secuencia. No incluye transcripciones. PolarQUAL calcula sus propios residuos y resúmenes; sus valores no son una reproducción numérica de las pruebas de secuencia del artículo.

## 6. Preparación e importación del corpus

### 6.1. Formatos

| Formato | Tratamiento |
|---|---|
| TXT | Una unidad por línea no vacía, UTF-8 |
| Markdown (.md) | Una unidad por línea; cabecera opcional y resto de sintaxis literal |
| DOCX | Una unidad por párrafo; documentos con elementos no admitidos se rechazan |
| Texto pegado | Una unidad por línea con identificador elegido por el investigador |
| CSV | Matriz codificada, separada por comas |
| XLSX | Matriz codificada en primera hoja |
| .pq | Proyecto ZIP con instantánea SQLite |
| .polarqual / .sqlite | Instantánea SQLite anterior compatible |

No se admite todavía PDF, audio, vídeo, transcripción automática, SRT/VTT ni intercambio nativo SDIS/GSEQ.

### 6.2. Unidades de significado y orden

Antes de importar, defina si la unidad será un turno, una intervención, un fragmento temático, una oración o cualquier otra unidad adecuada para el estudio. La aplicación no reconoce automáticamente las unidades semánticas.

Ejemplo de archivo `E01.txt`:

~~~text
Últimamente me siento nerviosa antes de salir.
Mi hermana me ayuda a organizar las actividades.
A veces me cuesta hablar de lo que me ocurre.
Cuando recibo apoyo me siento más tranquila.
~~~

Los archivos TXT y MD pueden incluir una cabecera opcional al principio, delimitada por líneas `---`. Utilice un campo `Nombre: valor` por línea; se aceptan nombres personalizados y valores con dos puntos. La cabecera no se convierte en unidades de análisis:

~~~text
---
Entrevistado: P01
Entrevistador: Investigadora
Fecha: 2026-01-02
Lugar: Sala 1
---

Últimamente me siento nerviosa antes de salir.
Mi hermana me ayuda a organizar las actividades.
~~~

Consulte [una entrevista de ejemplo con cabecera](examples/entrevista_con_cabecera.md). En **Entrevista → Corpus → Datos de la entrevista** se pueden revisar y editar los campos; pulse **Guardar cabecera** y después guarde el `.pq`. Evite datos identificativos innecesarios: el proyecto no está cifrado. El formato es una lista simple de campos de una línea, no admite estructuras YAML anidadas.

Para corregir una entrevista añadida manualmente o importada, use **Entrevista → Corpus → Editar texto de la entrevista**. Seleccione la entrevista y la unidad, modifique el fragmento y pulse **Guardar texto**. Si la unidad ya tenía codificaciones, se pide confirmación: sus códigos pasan a estar sin revisar y los resultados de análisis y acuerdo se invalidan. Las demás unidades y la cabecera se conservan. La edición corrige el texto de una unidad; no inserta ni elimina unidades. Guarde el `.pq` después de editar.

En esa misma zona puede descargar la entrevista seleccionada en TXT o MD con su cabecera, sin categorías ni resultados. Cada unidad debe tener texto y ocupar una sola línea para poder recuperar la misma segmentación al importarla. Si un párrafo contiene saltos de línea, corríjalo antes de exportar. Los huecos en la numeración se conservan; después de una cabecera, una línea vacía actúa como separador y las demás cuentan como huecos.

Cada archivo recibe como identificador de secuencia su nombre sin extensión. Use nombres únicos, como E01.txt y E02.txt. En texto pegado, indique el identificador de forma explícita.

**Importante sobre las líneas en blanco:** no generan filas, pero conservan el salto de numeración. Por ejemplo, las líneas 1 y 3 quedan como unidades 1 y 3; el motor no crea un par de retardo +2 entre ellas porque falta la unidad 2. Si una línea vacía solo es un separador visual, prepare una copia de trabajo que no contenga ese salto, de acuerdo con su protocolo.

Revise las preguntas del entrevistador, intervenciones, silencios y cortes antes de decidir qué integra cada secuencia. No concatene entrevistas independientes ni reordene segmentos por tema.

### 6.3. Importación de una matriz ya codificada

En **Codificación**, utilice **Importar matriz ya codificada**. La estructura de CSV o XLSX es:

| Columna | Requisito |
|---|---|
| sequence | Identificador de la entrevista o sesión |
| unit | Entero positivo que representa el orden |
| text | Texto de la unidad (opcional) |
| Una columna por código | Valores 0, 1 o NA |

Ejemplo CSV, con fines didácticos:

~~~csv
sequence,unit,text,ANS,CAL,OTR,APO
E01,1,"Me siento nerviosa",1,0,0,0
E01,2,"Mi hermana me ayuda",0,0,1,1
E01,3,"Ahora estoy tranquila",0,1,0,0
E02,1,"Tengo apoyo en casa",0,0,1,1
E02,2,"No sé qué hacer",1,0,0,0
~~~

Este conjunto es deliberadamente pequeño y no permite obtener conclusiones polares fiables; use el ejemplo sintético interno para explorar la ejecución.

Introduzca previamente los códigos ANS, CAL, OTR y APO en el editor de categorías. El archivo debe tener encabezados exactos y combinaciones únicas de sequence y unit. Los códigos tienen que coincidir con el libro de códigos. Los campos adicionales no forman parte del registro importado.

La interfaz carga la primera hoja de un XLSX; la función de R permite especificar otra hoja. Guarde identificadores con ceros iniciales como texto en Excel. Para CSV, utilice UTF-8, separador coma y comillas para textos con comas o saltos de línea.

La importación de una matriz sustituye el corpus actual: guarde previamente los datos que quiera conservar.

## 7. Instrumento de observación y categorías

Un instrumento ad hoc debe estar vinculado a las preguntas de investigación y sustentado por teoría, revisión del corpus y criterios operacionales (Anguera et al., 2018). PolarQUAL admite definiciones introducidas por el investigador; no genera categorías automáticamente.

### 7.1. Formato básico

En **Categorías → Código | definición**, introduzca una categoría por línea:

~~~text
ANS | Expresión explícita de nerviosismo o ansiedad
APO | Referencia a apoyo emocional o instrumental
CAL | Expresión explícita de calma o tranquilidad
~~~

Pulse **Aplicar categorías**.

El libro aplicado puede descargarse por separado en MD o TXT. Para volver a importarlo mediante el selector de archivos de PolarQUAL, elija MD.

También puede seleccionar **Importar libro de códigos Markdown (.md)**. Se admite una tabla Markdown con las columnas `Código` y `Definición` y, opcionalmente, las tres columnas `Dimensión`, `Exclusividad` y `Exhaustividad` juntas. Las reglas aceptan `0`/`1` o `no`/`sí`. Otra opción es una lista de líneas `- CODIGO | definición`, con los cinco campos cuando se incluyen dimensiones. El archivo describe el libro de códigos; no asigna automáticamente códigos a los fragmentos. Las categorías nuevas se crean como `NA`. Se permite sustituir categorías existentes que están completamente sin revisar; si una categoría eliminada ya contiene valores `0` o `1`, la importación se rechaza para preservar la codificación.

```markdown
| Código | Definición | Dimensión | Exclusividad | Exhaustividad |
| --- | --- | --- | --- | --- |
| ANS | Ansiedad | Emoción | 1 | 1 |
| CAL | Calma | Emoción | 1 | 1 |
| OTR | Otra emoción o ninguna | Emoción | 1 | 1 |
```

El identificador de código comienza por una letra ASCII y puede contener letras, números y guiones bajos. Es único; los nombres sequence, unit y text están reservados. Las definiciones no pueden contener barras verticales ni saltos de línea. La interfaz admite acentos en las definiciones y dimensiones.

### 7.2. Formato multidimensional

~~~text
ANS | Expresión de ansiedad | EMOCIONAL | 1 | 1
CAL | Expresión de calma | EMOCIONAL | 1 | 1
OTR | Otra expresión o no hay contenido emocional codificable | EMOCIONAL | 1 | 1
APO | Referencia a apoyo social | SOCIAL | 0 | 0
AIS | Referencia a aislamiento | SOCIAL | 0 | 0
~~~

Cada línea avanzada sigue la estructura:

~~~text
CODIGO | definición | dimensión | exclusividad | exhaustividad
~~~

| Exclusividad | Exhaustividad | Regla por dimensión |
|---:|---:|---|
| 0 | 0 | Cero o varias categorías |
| 1 | 0 | Como máximo una categoría |
| 0 | 1 | Al menos una al completar la codificación |
| 1 | 1 | Exactamente una al completar la codificación |

Todos los códigos de una misma dimensión deben compartir las mismas reglas. Una categoría sin dimensión es independiente. La exclusividad se comprueba incluso si hay códigos pendientes; la exhaustividad se exige cuando todos los códigos de la dimensión están revisados.

El código OTR del ejemplo es una decisión ilustrativa del instrumento, no una categoría obligatoria universal. La exclusividad no debe imponerse cuando el discurso contiene simultáneamente varios contenidos válidos.

La versión actual permite añadir categorías y quitar las que estén completamente sin revisar. Impide eliminar códigos que ya tengan valores registrados; las nuevas columnas se inicializan como NA y exigen revisión.

### 7.3. Manual de codificación recomendado

Mantenga externamente un manual con:

- Definición operacional y marco teórico.
- Inclusiones, exclusiones y ejemplos positivos y negativos.
- Criterios de segmentación.
- Tratamiento de negaciones, ironías, silencios y contenido ambiguo.
- Reglas de concurrencia y procedimiento de consenso.
- Fecha, versión y responsables del instrumento.

PolarQUAL almacena una definición breve, dimensión y reglas; aún no dispone de un manual estructurado, jerarquía profunda ni historial de versiones.

En **Proyecto → Opciones** se puede elegir español o inglés. La preferencia se guarda en el navegador; los textos y categorías aportados por el usuario se conservan en su idioma original. Cada área incluye un botón de ayuda contextual y el menú **Ayuda** contiene la guía general.

## 8. Codificación y cuantitización

En **Codificación**:

1. Seleccione la entrevista y la unidad; el desplegable muestra un avance del texto. Use **Anterior** y **Siguiente** para recorrerlas.
2. Lea el fragmento completo, que cambia al seleccionar otra unidad.
3. Marque todas las categorías presentes.
4. Pulse **Confirmar codificación completa**.
5. Repita para todas las unidades.

| Valor | Significado |
|---|---|
| 1 | Presencia confirmada |
| 0 | Ausencia confirmada |
| NA | No revisado o desconocido |

Confirmar asigna 1 a las categorías seleccionadas y 0 a las demás. No pulse confirmar si no ha revisado todas las categorías de esa unidad. **Marcar unidad sin revisar** restaura NA en todos sus códigos.

La cuantitización conserva una fila por unidad y una columna por categoría. Permite concurrencia entre categorías sin inventar un orden entre códigos de la misma unidad.

Una matriz con tres categorías y cuatro unidades puede ser:

| sequence | unit | ANS | APO | CAL |
|---|---:|---:|---:|---:|
| E01 | 1 | 1 | 0 | 0 |
| E01 | 2 | 1 | 1 | 0 |
| E01 | 3 | 0 | 1 | 1 |
| E01 | 4 | 0 | 0 | 1 |

En Análisis se muestra una guía y la lista completa de unidades con categorías pendientes (entrevista, número, fragmento y códigos sin revisar). La interfaz bloquea el análisis mientras queden NA en cualquier categoría; complete esas unidades en Codificación. No se eliminan unidades automáticamente, porque hacerlo podría cambiar la secuencia y los retardos. El motor de R admite datos desconocidos y excluye los pares afectados de sus respectivos recuentos; esta diferencia debe documentarse cuando se use el motor directamente.

## 9. Control de calidad del dato

### 9.1. Acuerdo intercodificadores

La pestaña **Acuerdo** permite importar dos matrices CSV (codificador A y B) que compartan exactamente las mismas secuencias, unidades y códigos definidos en el instrumento.

La aplicación ordena ambos registros y compara las claves de unidad. Corresponde al investigador comprobar que los segmentos y el significado de los códigos sean realmente idénticos.

Para cada código se informa:

- `n`: número de unidades con ambos valores conocidos.
- `agreement`: proporción de acuerdo observado.
- `kappa`: kappa de Cohen.

El coeficiente sigue la formulación de Cohen (1960):

$$
\kappa=\frac{P_o-P_e}{1-P_e}
$$

donde $P_o$ es la proporción de acuerdos observados y $P_e$ la proporción esperada a partir de las frecuencias marginales de ambos codificadores. Si $P_e=1$, el coeficiente no es estimable.

No interpretar el kappa de manera aislada: la prevalencia de categorías, el número de casos y el diseño de codificación pueden afectar al resultado. No hay un umbral de calidad obligatorio incorporado.

### 9.2. Alcance actual

El acuerdo se calcula para categorías binarias, no para la coincidencia de límites de fragmentos ni para un sistema completo multinomial. El programa no resuelve discrepancias ni genera automáticamente una matriz de consenso. Revise las diferencias externamente y cargue la codificación definitiva antes del análisis.

## 10. Análisis secuencial

El análisis secuencial explora asociaciones entre categorías a distintas distancias en un registro (Sackett, 1980; Bakeman & Quera, 2011).

En PolarQUAL, el retardo representa una distancia en números de unidad dentro de una misma secuencia, no segundos ni número de palabras.

~~~text
Retrospectivo                  Focal                 Prospectivo
 -5   -4   -3   -2   -1          0          +1   +2   +3   +4   +5
                         F(t) = categoría focal
~~~

Para cada pareja ordenada de categorías F y T y cada retardo k, el motor reúne los pares F(t), T(t+k). Los extremos y todos los pasos intermedios deben pertenecer a la misma secuencia y existir en la numeración. Los pares con NA en alguno de sus dos códigos no contribuyen a la tabla.

El retardo cero cuantifica coocurrencia y se conserva en las tablas, pero no se incorpora al cálculo del Zsum polar.

### 10.1. Tabla de contingencia

| | T presente | T ausente |
|---|---:|---:|
| F presente | a | b |
| F ausente | c | d |

$$
N=a+b+c+d,\quad p_F=\frac{a+b}{N},\quad p_T=\frac{a+c}{N}
$$

La frecuencia esperada bajo el modelo de independencia de esa tabla es:

$$
E=Np_Fp_T
$$

La probabilidad condicionada de T dado F es $a/(a+b)$, cuando el denominador es positivo.

### 10.2. Residuos ajustados

Para la celda de presencia conjunta se utiliza el residuo ajustado (Haberman, 1973):

$$
Z=\frac{a-E}{\sqrt{E(1-p_F)(1-p_T)}}
$$

El signo positivo indica presencia conjunta superior a la esperada por los márgenes de esa tabla; el negativo, inferior. Si el denominador es cero o indefinido, se devuelve NA.

Ejemplo manual: a=30, b=10, c=10, d=50. N=100; pF=pT=0,4; E=16; denominador=2,4; Z=14/2,4=5,8333. La probabilidad condicionada es 0,75.

PolarQUAL marca como `sparse` las tablas con alguna frecuencia esperada inferior a 5, o sin pares válidos. Esta alerta no convierte automáticamente los resultados restantes en inferencias válidas.

### 10.3. Convenciones específicas de la versión actual

- Los recuentos se agrupan entre entrevistas antes de calcular los márgenes y los residuos.
- Las entrevistas largas tienen más peso en la agrupación de pares.
- Los retardos positivos y negativos se calculan manteniendo la focal en t.
- Se trata de un modelo de pares binarios, no de una implementación certificada de todos los tipos de registro de GSEQ.
- Por construcción, las matrices de Zsum retrospectivo y prospectivo son transpuestas entre sí en este motor. Esta propiedad debe examinarse al comparar con la retrospectividad genuina publicada.
- No se realizan pruebas que controlen la dependencia entre retardos o entre unidades de una misma entrevista.

## 11. Coordenadas polares

La técnica de Sackett (1980) sintetiza las relaciones secuenciales mediante coordenadas polares. La literatura metodológica distingue la retrospectividad clásica de la genuina (Anguera, 1997; Gorospe Egaña & Anguera Argilaga, 2000). PolarQUAL aspira a reproducir esta última tras un proceso de validación explícito.

### 11.1. Estadísticos Zsum

Para m retardos en cada dirección:

$$
X=Z_{sum,pros}=\frac{\sum_{k=1}^{m}Z_{+k}}{\sqrt{m}}
$$

$$
Y=Z_{sum,retro}=\frac{\sum_{k=1}^{m}Z_{-k}}{\sqrt{m}}
$$

Los dos conjuntos excluyen el retardo cero. En esta versión, si falta algún residuo de los retardos seleccionados, no se estima el vector completo.

### 11.2. Radio y ángulo

$$
r=\sqrt{X^2+Y^2}
$$

$$
\theta=\operatorname{atan2}(Y,X)\frac{180}{\pi}\pmod{360}
$$

Los ángulos se expresan en grados desde el eje horizontal positivo en sentido antihorario, dentro del intervalo [0,360). Un vector de radio cero tiene ángulo no definido.

### 11.3. Cuadrantes

| Cuadrante | X prospectivo | Y retrospectivo | Lectura asociativa convencional |
|---|---:|---:|---|
| I | + | + | Asociación positiva en ambas direcciones; activación mutua |
| II | − | + | Inhibición prospectiva y activación retrospectiva |
| III | − | − | Asociación negativa en ambas direcciones; inhibición mutua |
| IV | + | − | Activación prospectiva e inhibición retrospectiva |

Los vectores con X=0 o Y=0 se etiquetan como Axis; no se asigna un cuadrante arbitrario. Estas etiquetas describen relaciones estadísticas y no implican causalidad.

### 11.4. Umbral convencional de 1,96

El umbral inicial es 1,96 y la aplicación marca `above_threshold = TRUE` cuando el radio es estrictamente mayor que dicho valor. Puede modificarse antes de calcular.

El umbral es **descriptivo y convencional**, no un valor p calibrado para el radio. La combinación de residuos y la distribución del radio no justifican automáticamente interpretar 1,96 como significación conjunta al 5 %. Aun bajo dos coordenadas normales estándar independientes, el radio no sigue una normal estándar. El motor no calcula valores p ajustados, permutaciones ni intervalos de confianza.

Rodríguez Medina et al. (2026) han propuesto una corrección explícita del umbral clásico. Si X e Y son normales estándar independientes bajo la hipótesis nula, r sigue una distribución de Rayleigh y el valor crítico para α = 0,05 es √χ²(2; 0,95) ≈ 2,4477; con 1,96, la tasa teórica de falsos positivos es aproximadamente 14,6 %. Este hallazgo es prioritario para el desarrollo. En la interfaz actual puede introducirse 2,4477 como umbral descriptivo de sensibilidad, pero no se garantiza que los Zsum calculados satisfagan los supuestos de independencia y normalidad. No se ha modificado el valor inicial del programa ni implementado una prueba inferencial calibrada.

### 11.5. Ejemplo aritmético independiente

Si X=3 y Y=4, entonces r=5, el ángulo es aproximadamente 53,13° y el vector pertenece al cuadrante I. Este ejemplo comprueba la geometría, no la significación de una relación real.

## 12. Matrices, gráficos y recuperación del discurso

### 12.1. Configuración de la interfaz

En **Análisis**, configure entre 1 y 20 retardos por dirección (5 por defecto); el motor programático admite hasta 100. Revise la codificación, acepte la advertencia experimental y pulse **Calcular**. Un indicador permanece visible durante el cálculo. Puede seleccionar varias matrices para mostrarlas a la vez; se calculan todas con independencia de la selección. La interfaz limita el cálculo a 50 categorías.

Se calculan todas las parejas ordenadas de categorías, incluidas las autorrelaciones. Con C categorías y m retardos, se generan C² vectores y C²(2m+1) filas de retardos.

### 12.2. Matrices finales

| Campo / archivo | Descripción |
|---|---|
| prospective.csv | Zsum prospectivo |
| retrospective.csv | Zsum retrospectivo |
| radius.csv | Magnitud vectorial |
| angle.csv | Ángulo en grados |
| quadrant.csv | Cuadrante o Axis |
| above_threshold.csv | Superación del umbral convencional |

En cada matriz, las filas representan categorías focales y las columnas categorías condicionadas. NA indica un resultado no estimable. La diagonal se conserva.

La tabla `vectors.csv` reúne focal, target, prospective, retrospective, radius, angle, quadrant y above_threshold.

La tabla `lags.csv` incluye focal, target, lag, n, missing, a, b, c, d, expected, p_cond, p_marginal, z y sparse. expected es la frecuencia esperada de la celda a; no se exportan como columnas las otras tres esperadas.

### 12.3. Mapa vectorial

Seleccione una categoría focal. El eje horizontal representa X y el vertical Y; el gráfico usa la misma escala en ambos ejes. Una circunferencia discontinua representa el umbral. El color verde azulado distingue los vectores que lo superan, y el gris los restantes. Los radios no estimables no se dibujan.

### 12.4. Retorno al material cualitativo

Seleccione una categoría focal, otra condicionada y un retardo. PolarQUAL recupera los pares de unidades elegibles con:

- Identificador de secuencia y números de ambas unidades.
- Códigos, valores binarios y retardo.
- Celda de contingencia (a, b, c, d o missing).
- Textos de la focal y la condicionada.

Se muestran las primeras 100 filas en pantalla; la exportación CSV contiene todos los pares recuperados. No son únicamente pares con doble presencia: las ausencias también contribuyen a los márgenes. Si el archivo original no incluía text, los fragmentos estarán vacíos.

Use estos resultados para identificar patrones, contraejemplos y casos discrepantes, y volver al contexto completo del discurso. La interpretación cualitativa final corresponde al investigador.

## 13. Proyectos y exportaciones

### 13.1. Guardar y abrir proyectos

En **Proyecto → Guardar proyecto .pq** descarga un archivo `.pq`, que es un ZIP real con una base `project.sqlite`. Puede abrirlo mediante **Proyecto → Abrir proyecto**; también se admiten las instantáneas SQLite anteriores `.polarqual` y `.sqlite`. Si ya hay un corpus, abrir un proyecto pide confirmación antes de sustituirlo.

Para empezar desde cero, seleccione **Nuevo proyecto** y confirme **Crear proyecto vacío**. Guarde antes el proyecto actual si desea conservarlo: la acción borra de la sesión el corpus, los códigos y los resultados.

Puede guardar un `.pq` en cualquier etapa, incluso con solo entrevistas, solo categorías o antes de codificar. Las categorías se incorporan al importarlas o aplicarlas; no se crean categorías automáticas al añadir entrevistas.

El esquema actual (versión 4) contiene:

| Tabla | Contenido |
|---|---|
| manifest | Versión del esquema |
| segments | Secuencia, unidad y texto |
| codebook | Códigos, definiciones, dimensiones y reglas |
| interview_metadata | Campos de cabecera de cada entrevista |
| coding | Codificaciones binarias por unidad y código |
| analysis_settings | Retardos por dirección y umbral, cuando se guardan desde la interfaz |
| analysis_configuration, analysis_lags, analysis_vectors | Método, parámetros, tablas por retardo y vectores del último análisis calculado, si existe |
| agreement_results | Último resultado de acuerdo calculado, si existe |

Al abrir un proyecto, se restauran los retardos y el umbral guardados, así como los resultados disponibles; las matrices se reconstruyen a partir de los vectores guardados. Si se cambia un parámetro o la codificación, el análisis queda invalidado y debe volver a calcularse. La selección de categoría, matriz y fragmento es una preferencia de visualización y no se conserva. Los resultados de acuerdo se guardan, pero no los archivos originales de los codificadores.

El lector admite también proyectos de esquemas 1, 2 y 3; los de esquemas 1 y 2 no contienen resultados ni parámetros de análisis y deben recalcularse. Los proyectos nuevos de esquema 4 no se abren en versiones anteriores que solo admiten hasta el esquema 3. No se almacenan historial de cambios ni documentos originales completos.

### 13.2. Exportar resultados

El ZIP de resultados incluye todas las matrices calculadas, vectores, retardos, gráficos PNG para todas las categorías focales, libro de categorías, matriz codificada sin texto y configuración. No incluye los textos ni las cabeceras de las entrevistas; guarde un proyecto `.pq` para conservarlos.

| Acción | Salida |
|---|---|
| Descargar codificación CSV | polarqual-codificacion.csv, con texto y codificaciones |
| Guardar proyecto .pq | proyecto.pq |
| Exportar resultados ZIP | polarqual-resultados.zip |
| Exportar fragmentos CSV | fragmentos-privados.csv |

El ZIP incluye vectors.csv, lags.csv, las seis matrices, codebook.csv, events.csv (sin columna text) y configuration.txt (parámetros del motor y sessionInfo de R).

En **Codificación → Descargar codificación** se puede elegir CSV, TXT o MD. CSV permite volver a importar la matriz; TXT contiene los mismos datos separados por comas con extensión `.txt`, y MD presenta una tabla para consulta que no se importa como matriz. Los tres incluyen texto y códigos, pero no las cabeceras ni los resultados del análisis.

No hay exportación nativa a Word, Excel o PDF de informes en esta versión. Los CSV pueden abrirse con herramientas libres, por ejemplo LibreOffice Calc. La ausencia de texto en events.csv no garantiza anonimato: los identificadores y categorías también pueden revelar información.

## 14. Uso programático desde R

Las funciones no dependen de la interfaz Shiny. Desde la raíz del repositorio:

~~~r
source("R/engine.R")
source("R/corpus.R")
source("R/dimensions.R")
source("R/import.R")
source("R/project.R")
source("R/retrieval.R")

libro <- parse_book(paste(
  "ANS | Ansiedad",
  "APO | Apoyo social",
  "CAL | Calma",
  sep = "\n"
))

# Corpus completamente sintético; no contiene entrevistas reales.
datos <- do.call(rbind, lapply(1:4, function(i) {
  u <- 1:60
  data.frame(
    sequence = paste0("SIM", i),
    unit = u,
    text = paste("Unidad sintética", u),
    ANS = as.integer((u + i) %% 7 < 3),
    APO = as.integer((u + i + 1) %% 7 < 3),
    CAL = as.integer((u + i) %% 5 < 2)
  )
}))

datos <- validate_events(datos, libro$code)
check_dimensions(datos, libro)

resultado <- analyze_polar(
  datos,
  codes = libro$code,
  m = 5,
  threshold = 1.96
)

head(resultado$lags)
resultado$vectors
resultado$matrices$radius
resultado$matrices$quadrant

plot_polar(resultado$vectors, focal = "ANS", threshold = 1.96)

pares <- retrieve_pairs(
  datos, libro$code,
  focal = "ANS", target = "APO", k = 1
)
head(pares)
~~~

Guardar un gráfico de manera programática:

~~~r
grDevices::pdf("mapa-polar-ANS.pdf", width = 8, height = 8)
plot_polar(resultado$vectors, "ANS")
grDevices::dev.off()
~~~

Guardar un proyecto en una ruta nueva y recuperarlo:

~~~r
ruta <- tempfile(fileext = ".pq")
save_project(ruta, datos, libro)
recuperado <- load_project(ruta)
unlink(ruta)
~~~

Para archivos reales, seleccione explícitamente una ruta privada que no exista todavía; save_project no sobrescribe archivos existentes.

Los ejemplos muestran la API del motor; las pruebas automatizadas verifican los componentes principales, pero no sustituyen la validación externa.

## 15. Arquitectura y archivos

~~~text
PolarQUAL/
├── app.R
├── R/
│   ├── engine.R
│   ├── corpus.R
│   ├── dimensions.R
│   ├── import.R
│   ├── project.R
│   └── retrieval.R
├── docs/
│   └── metodologia.md
├── tests/
│   └── test_engine.R
├── README.md
├── ROADMAP.md
├── LICENSE
└── .gitignore
~~~

| Archivo | Responsabilidad |
|---|---|
| app.R | Menús Proyecto y Entrevista; áreas Categorías, Codificación, Análisis y Acuerdo; ayudas contextual y general |
| R/engine.R | Validación de matrices, formación de pares, residuos, coordenadas y gráficos |
| R/corpus.R | Segmentación básica, inicialización de códigos, kappa de Cohen |
| R/dimensions.R | Libro de códigos multidimensional y reglas |
| R/import.R | Lectura de documentos y matrices |
| R/project.R | Guardado de proyectos `.pq` y lectura de SQLite anterior |
| R/retrieval.R | Trazabilidad de pares discursivos |
| docs/metodologia.md | Especificación estadística experimental |
| tests/test_engine.R | Pruebas de regresión numéricas y de datos |
| ROADMAP.md | Plan de desarrollo (puede contener referencias a versiones previas) |

El proyecto todavía no se distribuye como paquete R formal; no dispone de DESCRIPTION/NAMESPACE, renv.lock, instaladores ni contenedor. Tiene una configuración de integración continua para Windows, macOS y Linux; el estado de cada ejecución puede consultarse en [GitHub Actions](https://github.com/ppmena/PolarQUAL/actions).

## 16. Pruebas y validación científica

### 16.1. Pruebas disponibles

Con las dependencias instaladas, ejecute desde la raíz:

~~~bash
Rscript tests/test_engine.R
Rscript tests/test_independent.R
Rscript tests/test_markdown_book.R
Rscript tests/test_project_analysis.R
Rscript tests/test_example_complete.R
Rscript tests/test_navigation.R
Rscript tests/test_functional.R
Rscript tests/test_formats.R
Rscript tests/test_interview_metadata.R
Rscript tests/test_interview_edit.R
Rscript tests/test_component_exports.R
Rscript tests/test_analysis_readiness.R
Rscript tests/test_plot_and_matrices.R
~~~

Desde RStudio:

~~~r
source("tests/test_engine.R")
~~~

El script contiene comprobaciones de residuos calculados manualmente, denominadores degenerados, valores ausentes, límites entre entrevistas, huecos, signos y cuadrantes, Zsum, umbral estricto, acuerdo, SQLite, recuperación de pares, reglas dimensionales y lectura CSV.

La comprobación adicional `Rscript tests/test_independent.R` compara 100 tablas de contingencia con los residuos estandarizados de `chisq.test`, contrasta la enumeración de pares con un procedimiento independiente y verifica un vector polar calculado manualmente. Estas comprobaciones no sustituyen la comparación externa con HOISAN o GSEQ.

Una primera comparación con GSEQ 5.1.23 mostró coincidencia, dentro del redondeo de la exportación, para las frecuencias y residuos de los retardos −5 a −1 y +1 a +5 de un caso sintético. El procedimiento, las salidas y sus límites se describen en [Validación exploratoria con GSEQ](docs/validacion-gseq.md). La equivalencia general y la comparación con HOISAN siguen pendientes.

**Estado:** las baterías y la carga de Shiny se han ejecutado correctamente en Windows con R 4.3.1. Existe una comparación externa limitada con GSEQ para un caso sintético; no se ha medido la cobertura ni demostrado la equivalencia general.

### 16.2. Plan de validación

| Nivel | Comprobación | Estado |
|---|---|---|
| V1 | Casos manuales y pruebas de regresión | Superadas localmente; cobertura no medida |
| V2 | Pruebas de importación DOCX/XLSX y sesiones Shiny | Ejecutadas localmente; cobertura no medida |
| V3 | Contraste de frecuencias y residuos con GSEQ | Parcial: un caso sintético, retardos −5 a −1 y +1 a +5 |
| V4 | Contraste de Zsum, radios, ángulos y cuadrantes con HOISAN | Pendiente |
| V5 | Verificación explícita de retrospectividad genuina y tipos de registro | Pendiente |
| V6 | Casos publicados de observación indirecta y corpus de referencia autorizados | Pendiente |
| V7 | Reproducibilidad, sensibilidad, privacidad y multiplataforma | Pendiente |

La comparación externa requiere utilizar los mismos datos, tipos de registro, límites de secuencia, políticas de faltantes, categorías, retardos y versiones de software. Deben conservarse los resultados intermedios, documentarse tolerancias y explicar discrepancias. Una coincidencia de gráficos no sustituye la comparación de frecuencias, residuos y vectores.

La literatura de referencia incluida al final orienta este programa de trabajo; su consulta bibliográfica no certifica el código.

## 17. Limitaciones y alcance

- Segmentación automática por líneas/párrafos, no por unidades de significado interpretadas.
- No se conserva una copia byte a byte del archivo original ni sus posiciones de caracteres; conserve los originales fuera del proyecto.
- No hay edición avanzada de segmentos ni reconocimiento de hablantes.
- DOCX complejos con tablas u otros elementos pueden rechazarse; solo se trabaja con párrafos extraídos.
- El análisis de acuerdo utiliza dos codificadores sobre unidades comunes; no hay consenso integrado, acuerdo de segmentación ni alfa de Krippendorff.
- No se ha implementado la importación SDIS/GSEQ, estados con duración o intervalos temporales.
- No hay comparación de grupos, análisis de redes, frecuencia descriptiva independiente ni modelos multinivel.
- Los residuos de tablas agrupadas no ajustan la heterogeneidad de participantes.
- No hay inferencia calibrada, correcciones por multiplicidad o estimaciones de incertidumbre.
- No se ha demostrado equivalencia con HOISAN ni con la retrospectividad genuina.
- No hay integración de IA, transcripción automática ni trabajo multiusuario seguro. La interfaz está disponible en español e inglés.
- Los archivos SQLite no están cifrados y los cambios no se guardan automáticamente.
- Cargar un ejemplo, una matriz o un proyecto pide confirmación si ya hay un corpus o categorías aplicadas. La importación de matrices utiliza las categorías aplicadas; aplique los cambios del editor antes de importar. Guarde primero si desea conservar el trabajo actual.

## 18. Privacidad y reproducibilidad

PolarQUAL está concebido para ejecutarse localmente en 127.0.0.1. El código de análisis no llama a modelos de IA ni APIs externas. La descarga e instalación de dependencias requiere acceso a Internet. No se ofrece una garantía de seguridad o conformidad automática con el RGPD.

El repositorio de GitHub es público. **Nunca suba entrevistas reales, proyectos, exportaciones, datos de participantes o credenciales al repositorio.** .gitignore excluye varios tipos de base de datos y carpetas privadas, pero no impide publicar cualquier CSV, DOCX o dato identificable.

Recomendaciones:

- Pseudonimice los participantes y elimine identificadores innecesarios.
- Trabaje en almacenamiento privado con controles de acceso.
- No exponga el servidor Shiny a Internet sin un diseño de seguridad institucional.
- Conserve originales, instrumento, protocolo, decisiones y versiones de codificación.
- Archive la versión exacta del repositorio y el resultado de sessionInfo().
- Registre los retardos, el umbral, las reglas de exclusión y los criterios de interpretación.
- No publique fragmentos o matrices sin revisar el riesgo de reidentificación.

Para reproducir un análisis, conserve la instantánea del proyecto, el archivo configuration.txt de la exportación de resultados y el identificador de commit utilizado.

## 19. Resolución de problemas

| Situación | Solución |
|---|---|
| R no encuentra app.R | Cambiar al directorio raíz de la carpeta descargada |
| Falta un paquete | Instalar las seis dependencias indicadas |
| No aparece la aplicación en GitHub | GitHub almacena el código; descargarlo y ejecutar Shiny localmente |
| No admite un DOCX | Convertir a TXT UTF-8, revisar el orden y las unidades |
| Identificador duplicado | Asignar un nombre único a cada entrevista |
| No se admite un código | Usar letras ASCII, números y guiones bajos; evitar duplicados |
| Error de dimensión | Revisar presencia de categorías y reglas de exclusividad/exhaustividad |
| Hay unidades sin revisar | Completar su codificación; no sustituir NA por cero indiscriminadamente |
| No aparece un vector | Revisar márgenes constantes, falta de pares, huecos y retardos no estimables |
| Faltan fragmentos | Verificar que la matriz incluye text y que la focal/condicionada y el retardo son correctos |
| Excel altera identificadores | Importar identificadores como texto |
| No se abre un proyecto | Verificar que sea un archivo `.pq` válido o un SQLite anterior con esquema compatible |
| Se perdió una sesión | Restaurar la última instantánea guardada; no existe autoguardado |

Si persiste un problema, abra un [issue](https://github.com/ppmena/PolarQUAL/issues) con los pasos, el mensaje de error, la versión de R y un ejemplo sintético mínimo. No adjunte datos sensibles.

## 20. Hoja de ruta y contribuciones

El trabajo prioritario es la validación metodológica del motor, antes de añadir extensiones inferenciales.

1. Ejecutar y ampliar las pruebas automatizadas.
2. Mantener y ampliar la integración continua en GitHub Actions.
3. Preparar conjuntos de referencia públicos o sintéticos y comparación HOISAN/GSEQ.
4. Mejorar segmentación, gestión de hablantes y conservación de documentos originales.
5. Implementar gestión multiobservador, discrepancias y consenso.
6. Incorporar auditoría, versiones y metadatos de investigación.
7. Añadir comparación de grupos, redes y análisis de sensibilidad.
8. Estudiar modelos nulos y permutaciones que respeten las secuencias; no asumir intercambiabilidad indiscriminada.
9. Ampliar los informes reproducibles, el empaquetado y la documentación bilingüe.
10. Evaluar IA local opcional bajo revisión humana.

Se aceptan propuestas metodológicas, casos sintéticos, mejoras de documentación, correcciones y pruebas. Toda modificación estadística debería aportar referencias, supuestos, casos de prueba y criterios de aceptación.

Para contribuir, cree una rama de trabajo a partir de main, realice cambios acotados, ejecute las pruebas y abra un pull request. Mantenga los datos sensibles fuera de Git.

## 21. Cómo citar PolarQUAL

Mientras no exista una publicación específica o una versión archivada con DOI, puede citarse provisionalmente el software a través de su repositorio, identificando el commit empleado. No se atribuye autoría académica individual sin confirmación de los responsables.

> PolarQUAL. (s. f.). *PolarQUAL: Qualitative and Mixed Methods Polar Coordinate Analysis* (versión 0.4.3 experimental) [Software]. GitHub. https://github.com/ppmena/PolarQUAL

Esta referencia es una propuesta provisional, no una cita oficial con DOI. Añada las fuentes metodológicas pertinentes y describa en su manuscrito el estado experimental del software, la unidad de análisis, las reglas de codificación, el procedimiento y las convenciones estadísticas.

## 22. Referencias bibliográficas (APA 7)

Las siguientes fuentes se presentan en formato APA 7, con DOI o enlace editorial cuando se ha identificado uno. Incluyen artículos científicos, una monografía y antecedentes históricos (capítulo y comunicación). Las referencias históricas de Sackett (1980) y Anguera (1997) se han contrastado mediante la bibliografía publicada de El Khayat et al. (2024); no se ha verificado directamente el texto completo de ambos originales.

### Referencias

Anguera, M. T. (1997). *From prospective patterns in behavior to joint analysis with a retrospective perspective* [Comunicación en coloquio]. Colloque sur invitation Méthodologie d’Analyse des Interactions Sociales, Université de la Sorbonne, París, Francia.

Anguera, M. T., Blanco-Villaseñor, A., Losada, J. L., & Sánchez-Algarra, P. (2020). Integración de elementos cualitativos y cuantitativos en metodología observacional. *Ámbitos. Revista Internacional de Comunicación*, (49), 49–70. https://doi.org/10.12795/Ambitos.2020.i49.04

Anguera, M. T., Portell, M., Chacón-Moscoso, S., & Sanduvete-Chaves, S. (2018). Indirect observation in everyday contexts: Concepts and methodological guidelines within a mixed methods framework. *Frontiers in Psychology, 9*, Article 13. https://doi.org/10.3389/fpsyg.2018.00013

Arias-Pujol, E., & Anguera, M. T. (2020). A mixed methods framework for psychoanalytic group therapy: From qualitative records to a quantitative approach using T-pattern, lag sequential, and polar coordinate analyses. *Frontiers in Psychology, 11*, Article 1922. https://doi.org/10.3389/fpsyg.2020.01922

Bakeman, R., & Quera, V. (2011). *Sequential analysis and observational methods for the behavioral sciences*. Cambridge University Press. https://doi.org/10.1017/CBO9781139017343

Bonilla R., P., Armadans, I., & Anguera, M. T. (2024). Focus group on conflict management in the classroom in secondary education in Costa Rica: Mixed methods approach. *Frontiers in Psychology, 15*, Article 1407433. https://doi.org/10.3389/fpsyg.2024.1407433

Cochran, W. G. (1954). The combination of estimates from different experiments. *Biometrics, 10*(1), 101–129. https://doi.org/10.2307/3001666

Cohen, J. (1960). A coefficient of agreement for nominal scales. *Educational and Psychological Measurement, 20*(1), 37–46. https://doi.org/10.1177/001316446002000104

El Khayat, M., Rivero, M., & Anguera, M. T. (2024). Being a Pakistani mother in Catalonia: A mixed methods study. *Frontiers in Psychology, 15*, Article 1386029. https://doi.org/10.3389/fpsyg.2024.1386029

Gorospe Egaña, G., & Anguera Argilaga, M. T. (2000). Modificación de la técnica clásica de coordenadas polares mediante un desarrollo distinto de la retrospectividad: Aplicación al tenis. *Psicothema, 12*(Supl. 2), 279–282. https://reunido.uniovi.es/index.php/PST/article/view/7691

Haberman, S. J. (1973). The analysis of residuals in cross-classified tables. *Biometrics, 29*(1), 205–220. https://doi.org/10.2307/2529686

Hernández Mendo, A., López López, J. A., Castellano Paulis, J., Morales Sánchez, V., & Pastrana Brincones, J. L. (2012). HOISAN 1.2: Programa informático para uso en metodología observacional. *Cuadernos de Psicología del Deporte, 12*(1), 55–78. https://doi.org/10.4321/S1578-84232012000100006

Rodríguez Medina, J., Arias, B., & Hernández-Mendo, A. (2026). Análisis de coordenadas polares en metodología observacional: Corrección del umbral crítico e impacto en el error tipo I. *Cuadernos de Psicología del Deporte, 26*(1), 147–161. https://doi.org/10.6018/cpd.691181

Sackett, G. P. (1980). Lag sequential analysis as a data reduction technique in social interaction research. In D. B. Sawin, R. C. Hawkins, L. O. Walker, & J. H. Penticuff (Eds.), *Exceptional infant: Psychosocial risks in infant-environment transactions* (pp. 300–340). Brunner/Mazel.

### Correspondencia entre fuentes y módulos

| Tema | Referencias | Módulo |
|---|---|---|
| Observación indirecta y cuantitización | Anguera et al. (2018, 2020) | Corpus, dimensiones, codificación |
| Concordancia | Cohen (1960) | cohen_binary |
| Análisis secuencial | Sackett (1980); Bakeman y Quera (2011) | event_pairs, residual_stats |
| Residuos ajustados | Haberman (1973) | residual_stats |
| Combinación de estadísticos | Cochran (1954); Sackett (1980) | polar_vector |
| Corrección del umbral y error tipo I | Rodríguez Medina et al. (2026) | Revisión inferencial prioritaria, pendiente |
| Retrospectividad genuina | Anguera (1997); Gorospe Egaña y Anguera Argilaga (2000) | Referencia para validación pendiente |
| Software de contraste | Hernández Mendo et al. (2012) | Validación externa pendiente |
| Aplicaciones discursivas | El Khayat et al. (2024); Bonilla R. et al. (2024); Arias-Pujol y Anguera (2020) | Diseño del flujo QUAL–QUAN–QUAL |

### Recursos técnicos complementarios

- [R Project](https://www.r-project.org/)
- [Shiny para R](https://shiny.posit.co/r/)
- [HOISAN: publicación original](https://revistas.um.es/cpd/article/view/162641)
- [GSEQ](https://www.mangold-international.com/en/products/software/gseq.html)
- [HOISAN_to_R: recurso de visualización](https://jairodmed.shinyapps.io/HOISAN_to_R_2022/)

## 23. Licencia

El material original de PolarQUAL se distribuye bajo la GNU General Public License, versión 3 o posterior, recogida en [LICENSE](LICENSE). Los archivos fuente llevan el identificador SPDX `GPL-3.0-or-later`. La licencia permite el uso, la modificación y la distribución, incluso comercial, bajo sus condiciones y mantiene los avisos de autoría. Quien distribuya versiones modificadas debe respetar sus obligaciones de licencia y disponibilidad del código fuente.

La [guía de idUS para software](https://guiasbus.us.es/idus/software) recomienda CC BY y establece un depósito delegado por la Biblioteca con licencia no exclusiva de distribución. Antes de depositar esta versión GPL, consulte con idUS la licencia de reutilización y los metadatos aplicables; no se presupone que el depósito o la aceptación se hayan realizado.

El código se ofrece sin garantía. No implica patrocinio ni aval de los autores de las referencias citadas. Las licencias de las dependencias y de los materiales científicos son independientes.

---

**PolarQUAL: del discurso a las relaciones secuenciales y de las relaciones al discurso.**

Proyecto experimental de ciencia abierta. Se agradecen especialmente contribuciones que permitan mejorar el rigor y la validación estadística.

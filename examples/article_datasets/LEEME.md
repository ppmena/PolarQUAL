# Tres conjuntos de datos de artículos científicos

Estos ejemplos se cargan desde **Proyecto → Biblioteca**. Las referencias, los enlaces a los datos y las notas de alcance quedan en la cabecera de cada secuencia; al guardar el proyecto PQ, se conservan también.

## 1. FIAS: interacción en una clase de chino

El artículo publica la secuencia completa de 900 observaciones FIAS (intervalos de 3 segundos) en la Tabla 2, además de la matriz de 899 pares en la Tabla 3. PolarQUAL carga la secuencia reproducida de esa tabla, con sus diez categorías. Es el ejemplo de comprobación más directa: los pares y la matriz se pueden contrastar con los valores impresos en el artículo. Se distribuye bajo **CC BY 4.0**, con atribución.

Referencia: Guo, X., Yang, W., & Guo, Y. (2025). “Analyzing Teacher–Student Verbal Interaction in Elementary Chinese Comprehensive Class: Insights from Flanders Interaction Analysis System”. *Behavioral Sciences, 15*(4), 429. [Artículo y datos](https://doi.org/10.3390/bs15040429).

## 2. MathDial: tutoría de matemáticas

Se descarga el conjunto de prueba publicado (test.csv) desde el repositorio de [MathDial](https://github.com/eth-nlped/mathdial). PolarQUAL conserva el orden de los turnos, el texto y las etiquetas de movimiento del tutor; los turnos de estudiante simulado usan una categoría propia. El artículo evalúa un conjunto de diálogos y modelos de tutoría, no retardos ni coordenadas polares: este ejemplo sirve para explorar secuencias con PolarQUAL, no para reproducir sus métricas originales. Los diálogos emparejan docentes humanos con estudiantes simulados por un modelo de lenguaje. Licencia de los datos: **CC BY 4.0**.

Referencia: Macina, J., Daheim, N., Chowdhury, S., Sinha, T., Kapur, M., Gurevych, I., & Sachan, M. (2023). “MathDial: A Dialogue Tutoring Dataset with Rich Pedagogical Properties Grounded in Math Reasoning Problems”. *Findings of EMNLP 2023*, 5602–5621. [Artículo](https://doi.org/10.18653/v1/2023.findings-emnlp.372).

## 3. TalkMoves: clases de matemáticas K–12

Se descarga test_data_63.xlsx, un subconjunto público de 63 clases. PolarQUAL convierte cada oración etiquetada en un evento y conserva la transcripción. El artículo evalúa modelos de clasificación de movimientos discursivos; el análisis de retardos de PolarQUAL es una relectura secuencial de esos datos, no la reproducción del análisis original. La biblioteca descarga los datos cuando se elige este ejemplo; no incluye el Excel dentro del repositorio. Licencia del conjunto: **CC BY-NC-SA 4.0**. El proyecto PQ con sus datos queda sujeto a esa licencia: atribución, uso no comercial y compartir las adaptaciones bajo la misma licencia.

Referencia: Suresh, A., Jacobs, J., Harty, C., Perkoff, M., Martin, J. H., & Sumner, T. (2022). “The TalkMoves Dataset: K-12 Mathematics Lesson Transcripts Annotated for Teacher and Student Discursive Moves”. *LREC 2022*, 4654–4662. [Artículo](https://aclanthology.org/2022.lrec-1.497/) · [Repositorio y licencia](https://github.com/SumnerLab/TalkMoves).

## Importante para interpretar resultados

Estos ejemplos ponen a prueba la importación, los códigos por secuencia, las cabeceras, las matrices y los gráficos de PolarQUAL con datos de distintos estudios. La concordancia exacta con una publicación solo se puede reclamar cuando se usan los mismos datos, segmentación, parámetros y estadísticos. En FIAS se puede comparar la matriz de frecuencias publicada; MathDial y TalkMoves ilustran reanálisis exploratorios de datos originalmente publicados para otros fines.

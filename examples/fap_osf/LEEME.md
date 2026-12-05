# Estudio publicado: secuencias FAPRS

## Referencia del artículo

Muñoz-Martínez, A. M., Stanton, C. E., Ta, J. D., Molaie, A. M., & Follette, W. C. (2022). *Linking process to outcome in Functional Analytic Psychotherapy: Evaluating the behavioral mechanism of change of a process-based therapy*. **Journal of Contextual Behavioral Science, 24**, 102–111. https://doi.org/10.1016/j.jcbs.2022.04.001

El artículo estudia tres casos de Psicoterapia Analítico Funcional con diseño de línea base múltiple. Utiliza secuencias de códigos FAPRS y análisis secuencial para examinar las respuestas del terapeuta a conductas clínicamente relevantes del cliente.

## Datos y material

- Artículo de acceso abierto: https://doi.org/10.1016/j.jcbs.2022.04.001
- Proyecto OSF de los autores: https://osf.io/rw26b/
- Libro de datos original: `Data / Raw Data FAPRS Sequences / Raw data code sequences.xlsx` en OSF. La biblioteca descarga ese fichero desde OSF al seleccionar **Proyecto → Biblioteca → Cargar estudio FAP (OSF)** y comprueba su huella MD5.
- El libro incluye hojas con secuencias por participante y sesión, más una hoja con el mapeo de números a códigos FAPRS. La biblioteca convierte las sesiones en secuencias independientes y guarda la cita del artículo y el enlace a OSF en la cabecera de cada secuencia.

El fichero bruto no se incluye en este repositorio porque OSF no muestra una licencia de reutilización para este proyecto. Se descarga directamente de la fuente pública cuando se carga el ejemplo. Tampoco se incluyen transcripciones de sesiones: las unidades contienen códigos, no texto discursivo.

## Cómo probarlo en PolarQUAL

1. Abra **Proyecto → Biblioteca → Cargar estudio FAP (OSF)**. Se necesita conexión a internet.
2. Revise las categorías importadas y las cabeceras, que conservan la cita y la procedencia.
3. En **Análisis**, configure un retardo y elija un umbral descriptivo. Marque el aviso experimental y pulse **Calcular**.
4. Revise las matrices y la tabla de retardos. Guarde el resultado en un proyecto `.pq` si quiere conservarlo.

## Alcance de la comprobación

Este conjunto permite comprobar que PolarQUAL descarga y lee una fuente de datos real, separa sesiones, asocia el libro de códigos, conserva la referencia en las cabeceras y ejecuta el cálculo sobre secuencias con códigos observados.

No es una réplica numérica del análisis del artículo. El estudio calcula probabilidades de transición y pruebas de tablas de contingencia con foco en relaciones concretas; PolarQUAL aplica su propio cálculo exploratorio de residuos binarios agrupados para cada par y resume retardos en vectores. La salida de PolarQUAL no debe presentarse como reproducción ni validación de los resultados publicados.

Las definiciones operativas completas pertenecen al sistema FAPRS y deben consultarse en el artículo y en el manual de FAPRS. Las descripciones breves del libro importado ayudan a reconocer las etiquetas; no sustituyen formación o manual de codificación.

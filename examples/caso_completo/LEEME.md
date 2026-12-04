# Ejemplo completo: bienestar y afrontamiento

Este caso es totalmente ficticio y se ha creado para practicar con PolarQUAL. Incluye seis entrevistas, 84 unidades de significado y ocho categorías organizadas en dos dimensiones: emoción y afrontamiento. Las categorías pueden coexistir en una misma unidad.

## Archivos

- `entrevistas/`: seis archivos TXT, una unidad por línea.
- `codificacion.md`: libro de códigos en Markdown, importable en Categorías.
- `codificacion_unidades.md`: tabla de revisión que muestra los códigos asignados a cada fragmento. Es una guía legible, no un archivo de importación de codificaciones.
- `matriz_codificada.csv`: las entrevistas con sus categorías ya asignadas; 1 indica presencia y 0 ausencia revisada.
- `proyecto_ejemplo.pq`: proyecto ZIP de PolarQUAL que contiene el corpus, los códigos, los parámetros y el análisis calculado.
- `resultados/`: vectores, retardos y matrices exportados como CSV.

## Abrir el proyecto completo

1. Abra una versión de PolarQUAL que admita proyectos de esquema 3 y resultados guardados.
2. En **Inicio → Abrir proyecto guardado**, seleccione `proyecto_ejemplo.pq`.
3. En **Codificación**, elija una entrevista y una unidad para ver sus códigos.
4. En **Análisis**, explore la categoría focal y las matrices; el cálculo ya está guardado.

También puede crear un proyecto desde cero, importar primero `codificacion.md` en Categorías y luego `matriz_codificada.csv` en Corpus como matriz codificada. Los TXT sirven para practicar la importación y codificación manual.

## Parámetros y alcance

El análisis usa cinco retardos por dirección y el umbral descriptivo 1,96. El motor calcula 64 pares focal-condicionada; ninguno de sus vectores quedó sin estimar. De las 704 tablas correspondientes a las combinaciones y retardos, 664 tienen alguna frecuencia esperada inferior a 5. Por ello, las cifras son adecuadas para explorar la interfaz, no para extraer conclusiones científicas o inferenciales. Los relatos y sus códigos son artificiales y no representan participantes reales.

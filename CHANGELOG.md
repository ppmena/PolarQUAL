# Historial de cambios

## En desarrollo

- Explica en la interfaz y la ayuda los formatos de entrevistas, categorías y matrices; permite exportar por separado entrevistas y categorías en TXT o MD, y codificación en CSV, TXT o MD.
- Permite corregir el texto de una unidad de entrevista desde Corpus, con confirmación y revisión de sus códigos cuando ya estaba codificada. Invalida los resultados afectados y conserva la cabecera y las demás unidades.

## 0.4.3 experimental

- Indica cuándo se está calculando, actualiza el gráfico al recalcular y permite mostrar varias matrices a la vez. Incorpora gráficos PNG para cada categoría focal en el ZIP y explica su contenido.

- Añade ayuda general y contextual, opciones de idioma en español e inglés y reorganiza los menús Proyecto y Entrevista.
- La vista de entrevistas muestra únicamente texto y cabeceras; las matrices codificadas se gestionan en Codificación.

- Añade una guía previa al análisis y una lista de unidades y categorías que aún deben revisarse.

- Evita desconexiones al sustituir un proyecto mientras hay seleccionada una entrevista del proyecto anterior.

- Presenta crear, abrir y guardar proyectos y la biblioteca mediante menús desplegables accesibles desde cualquier área de trabajo.

- Muestra una vista previa de cada unidad en el selector, el fragmento completo y controles para avanzar o retroceder durante la codificación.
- Importa y permite editar cabeceras sencillas de entrevistas TXT/MD; las conserva en los proyectos de esquema 4, compatibles con la lectura de esquemas anteriores.
- Permite guardar proyectos parciales sin corpus o sin categorías y evita crear categorías automáticamente al añadir entrevistas.

- Reorganiza la aplicación con menús Proyecto y Biblioteca y áreas separadas de Corpus y Categorías; incorpora ejemplos y la confirmación al sustituir el trabajo.
- Corrige la importación de matrices para usar el libro de categorías aplicado y descarta el acuerdo anterior al cambiar los archivos de codificadores.
- Restablece los parámetros de análisis al crear un proyecto nuevo.
- Añade pruebas funcionales de los flujos Shiny, formatos y entradas inválidas a la integración continua.

## 0.4.2 experimental

- Conserva en los proyectos `.pq` los retardos, el umbral y, cuando existen, los resultados del análisis y del acuerdo entre codificadores. Restaura matrices desde los vectores guardados y mantiene la lectura de proyectos anteriores.
- Añade un ejemplo completo ficticio con seis entrevistas, libro de códigos, matriz codificada y proyecto `.pq` con análisis guardado.
- Corrige el guardado de proyectos cuando se usan rutas relativas.

## 0.4.1 experimental

- Añade bibliotecas de sistema necesarias para instalar dependencias de R en el flujo de Linux y comprueba que la instalación haya tenido éxito. Las pruebas de esta versión se completaron en Windows, macOS y Linux.

## 0.4.0 experimental

- Guarda proyectos `.pq` como archivos ZIP que contienen una instantánea SQLite. Los proyectos SQLite anteriores `.polarqual` y `.sqlite` siguen siendo compatibles.
- Añade un botón para crear un proyecto vacío con confirmación previa.
- Importa libros de códigos Markdown en forma de lista o tabla, con dimensiones y reglas opcionales. Protege las categorías que ya contienen codificaciones.
- Mejora la lectura de caracteres acentuados cuando Windows inicia R con la configuración regional C.
- Añade ejemplos sintéticos de entrevista y libros de códigos, y pruebas de importación, persistencia y conservación de datos.
- Documenta una comparación limitada con GSEQ para un conjunto sintético; las frecuencias y residuos coinciden para retardos −5 a −1 y +1 a +5 dentro del redondeo de GSEQ.

Esta versión es experimental. No se ha demostrado la equivalencia general con GSEQ o HOISAN, ni la retrospectividad genuina. En la versión 0.4.0, los proyectos no almacenaban los resultados ni la configuración del análisis.

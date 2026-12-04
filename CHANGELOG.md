# Historial de cambios

## 0.4.1 experimental

- Añade bibliotecas de sistema necesarias para instalar dependencias de R en el flujo de Linux y comprueba que la instalación haya tenido éxito. La ejecución multiplataforma queda pendiente de confirmación en GitHub Actions.

## 0.4.0 experimental

- Guarda proyectos `.pq` como archivos ZIP que contienen una instantánea SQLite. Los proyectos SQLite anteriores `.polarqual` y `.sqlite` siguen siendo compatibles.
- Añade un botón para crear un proyecto vacío con confirmación previa.
- Importa libros de códigos Markdown en forma de lista o tabla, con dimensiones y reglas opcionales. Protege las categorías que ya contienen codificaciones.
- Mejora la lectura de caracteres acentuados cuando Windows inicia R con la configuración regional C.
- Añade ejemplos sintéticos de entrevista y libros de códigos, y pruebas de importación, persistencia y conservación de datos.
- Documenta una comparación limitada con GSEQ para un conjunto sintético; las frecuencias y residuos coinciden para retardos −5 a −1 y +1 a +5 dentro del redondeo de GSEQ.

Esta versión es experimental. No se ha demostrado la equivalencia general con GSEQ o HOISAN, ni la retrospectividad genuina. Los proyectos no almacenan todavía resultados ni configuración del análisis; deben recalcularse al abrirlos.

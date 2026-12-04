# PolarQUAL 0.2 experimental

Software libre GPL-3 para análisis de entrevistas, métodos mixtos y coordenadas polares. Motor experimental de pares binarios; equivalencia con HOISAN/GSEQ y retrospectividad genuina pendiente de validación.

## Instalación local

Descargar o clonar la rama develop, abrir su carpeta en R y ejecutar:

```r
install.packages(c('shiny','zip','DBI','RSQLite'))
shiny::runApp(host='127.0.0.1')
```

## Uso

Importar TXT (una unidad por línea), definir códigos, confirmar codificación de cada unidad, revisar la matriz y ejecutar el análisis. También se admite CSV con sequence, unit, text opcional y columnas binarias. Guardar o reabrir proyectos SQLite con extensión .polarqual. El ejemplo sintético no contiene datos reales. Los proyectos y fragmentos exportados contienen datos sin cifrar; no publicarlos en GitHub.

## Pruebas

Desde la raíz: `Rscript tests/test_engine.R`.

Consultar [metodología](docs/metodologia.md) y [roadmap](ROADMAP.md). No utilizar como software científico validado hasta completar la comparación externa. Sin garantía.

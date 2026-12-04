# Comparación exploratoria con GSEQ

## Caso y procedimiento

Se generaron dos sesiones sintéticas de 40 eventos cada una, con las categorías A, B y C mutuamente excluyentes y exhaustivas, sin huecos ni valores ausentes. El script `tests/prepare_external_benchmark.R` genera los datos en formato CSV y SDIS, junto con los resultados de PolarQUAL para retardos de −5 a +5. El SDIS se compiló y se analizó en GSEQ 5.1.23; se seleccionaron A, B y C como categorías dadas y objetivo, con las sesiones agrupadas.

Las exportaciones conservadas en `tests/fixtures/gseq/` tienen resultados redondeados a dos decimales. `retardos_menos5_a_mas5.txt` contiene diez bloques consecutivos de nueve filas, correspondientes a −5, −4, −3, −2, −1, +1, +2, +3, +4 y +5. No incluye el retardo cero. Las exportaciones no registran el retardo ni todas las opciones de análisis: la identificación de los bloques procede de la ejecución indicada y de su coincidencia numérica; no constituye una verificación independiente de los metadatos de configuración.

## Resultados

Para cada uno de los retardos −5 a −1 y +1 a +5, las nueve frecuencias observadas de GSEQ coinciden exactamente con las de PolarQUAL. Las nueve frecuencias esperadas y los nueve residuos ajustados coinciden dentro de 0,005001, margen que refleja el redondeo de GSEQ a dos decimales. Diferencias máximas absolutas para los retardos positivos:

| Retardo | Frecuencia esperada | Residuo ajustado |
| --- | ---: | ---: |
| +1 | 0,003590 | 0,004842 |
| +2 | 0,004737 | 0,004631 |
| +3 | 0,004595 | 0,004887 |
| +4 | 0,005000 | 0,003794 |
| +5 | 0,004286 | 0,004894 |

Para repetir la comprobación desde la raíz del repositorio:

```sh
Rscript tests/prepare_external_benchmark.R
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardo_1.txt 1
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_1_y_2.txt 2 2
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_1_a_5.txt 3 3
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_1_a_5.txt 4 4
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_1_a_5.txt 5 5
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_menos5_a_mas5.txt -5 1
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_menos5_a_mas5.txt -4 2
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_menos5_a_mas5.txt -3 3
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_menos5_a_mas5.txt -2 4
Rscript tests/compare_gseq.R tests/fixtures/gseq/retardos_menos5_a_mas5.txt -1 5
```

El último argumento selecciona el bloque correspondiente de la exportación acumulada. El script compara la salida conservada con el motor actual: no ejecuta GSEQ ni confirma automáticamente el retardo o las opciones utilizadas al generar la exportación.

## Alcance y límites

Esta coincidencia es una comprobación externa limitada, no una demostración general de equivalencia. Faltan, entre otras, comparaciones para el retardo cero, categorías simultáneas, datos ausentes, discontinuidades y tablas degeneradas. Tampoco se han contrastado los resultados con HOISAN, ni la retrospectividad genuina, ni Zsum y coordenadas polares con un programa de referencia. Los resultados no validan los umbrales inferenciales.

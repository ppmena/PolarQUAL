# Metodología y alcance experimental

Una fila representa una unidad discursiva. Cada entrevista o sesión independiente recibe un identificador de secuencia. El número de unidad conserva el orden original. Los códigos pueden coexistir: 1 = presencia, 0 = ausencia confirmada, NA = desconocido. No se concatenan entrevistas. Los huecos en la numeración interrumpen la formación de pares. La segmentación inicial por líneas requiere revisión humana.

## Motor de pares binarios

Para focal F, condicionada T y retardo k, se reúnen pares F(t), T(t+k) de la misma secuencia sin atravesar huecos. Se excluyen pares con valores desconocidos. Las tablas se agrupan entre secuencias antes de calcular residuos; entrevistas largas aportan más pares.

Tabla 2×2: a = ambas presentes, b = solo F, c = solo T, d = ninguna. N=a+b+c+d, pF=(a+b)/N, pT=(a+c)/N, E=N*pF*pT. Residuo ajustado: (a-E)/sqrt(E*(1-pF)*(1-pT)). Si el denominador no existe o es cero se informa NA. Se marcan tablas con alguna frecuencia esperada inferior a 5.

X=sum(Z positivos)/sqrt(m), Y=sum(Z negativos)/sqrt(m). Si falta cualquier residuo no se estima el vector. Radio=sqrt(X²+Y²); ángulo=atan2(Y,X) en grados [0,360). Retardo cero se conserva como coocurrencia y se excluye de Zsum. Los ejes se identifican aparte.

Radio > 1,96 es un umbral descriptivo convencional configurable, no una prueba calibrada de significación conjunta. El motor actual no demuestra equivalencia con la retrospectividad genuina de Anguera ni con HOISAN/GSEQ. La simetría transpuesta entre retardos opuestos resulta de esta operacionalización binaria; deben verificarse las convenciones del algoritmo original.

## Validación pendiente

- Revisar fuentes primarias de Sackett, Anguera, Gorospe, Bakeman y Quera.
- Obtener registros de referencia y salidas reproducibles de HOISAN/GSEQ.
- Comparar frecuencias, márgenes, residuos, Zsum y vectores por retardo y tipo de registro, registrando versiones y tolerancias.
- Documentar discrepancias e implementar convenciones verificadas como métodos separados.
- Validar concordancia, segmentación, concurrencia, límites y faltantes.

Lecturas iniciales pendientes de revisión detallada: https://doi.org/10.3389/fpsyg.2018.00013 y https://doi.org/10.3389/fpsyg.2024.1386029.

La proximidad discursiva no demuestra causalidad ni cronología de acontecimientos narrados. No utilizar esta versión como software científico validado.

# Proyecto final: Análisis del cobre y dólar en Chile

## Pregunta: ¿Cuánto se asocia una variación porcentual mensual del precio del cobre con la variación porcentual mensual del dólar observado en Chile, entre enero de 2016 y octubre de 2026?

## Datos
Descargados el 11/11/2026 desde la Base de Datos Estadísticos (BDE) del Banco Central de Chile, en formato `.xlsx`:

- **Cobre refinado BML** (dólares por libra), mensual, 130 meses. Enlace: https://si3.bcentral.cl/Siete/ES/Siete/Cuadro/CAP_EI/MN_EI11/EI_PROD_BAS/637185066927145616?cbFechaInicio=2016&cbFechaTermino=2026&cbFrecuencia=MONTHLY&cbCalculo=NONE&cbFechaBase=
- **Dólar observado** (pesos por dólar), mensual (promedio simple de valores diarios), 130 meses. Enlace: https://si3.bcentral.cl/Siete/ES/Siete/Cuadro/CAP_TIPO_CAMBIO/MN_TIPO_CAMBIO4/DOLAR_OBS_ADO?cbFechaInicio=2016&cbFechaTermino=2026&cbFrecuencia=MONTHLY&cbCalculo=NONE&cbFechaBase= 

Los archivos originales excel se encuentran en `data/raw/`.

## Plan de trabajo y reparto R / Stata
- `scripts/01_limpiar.R` (R): lee los `.xlsx` (hoja «Cuadro»), renombra columnas, une las series por fecha y calcula variaciones porcentuales. Guarda en `data/processed/datos_limpios.csv`.
- `scripts/02_describir.R` (R): descriptivos y dos figuras (series mensuales y dispersión) en `output/figuras/`, en PNG y PDF.
- `scripts/03_modelar.do` (Stata): estima `var_dolar ~ var_cobre`, repite el modelo sin julio de 2022 como chequeo de robustez, y exporta las tablas en `.tex` a `output/tablas/` y el log a `output/modelo_hito2.log`.
- **Por qué R:** es la herramienta que mejor manejo para limpiar datos y hacer gráficos (`ggplot2`).
- **Por qué Stata:** es la herramienta de estimación que vimos en clase, y `esttab` exporta las tablas ya listas para LaTeX, sin copiarlas a mano.

## Cómo correrlo
Requisitos: R con los paquetes `readxl`, `dplyr`, `ggplot2` y `modelsummary`; Stata 18 (el do-file instala `estout` si falta); RStudio con Quarto; Overleaf para el informe.

1. Abrir `Proyecto_final.Rproj` en RStudio (así las rutas relativas funcionan).
2. En R, ejecutar en orden `scripts/01_limpiar.R` y luego `scripts/02_describir.R`. El primero genera `data/processed/datos_limpios.csv`; el segundo, las figuras en `output/figuras/`.
3. En Stata, fijar la carpeta de trabajo en la raíz del proyecto con `cd` (con la ruta de tu computador, escrita en la ventana de comandos, no dentro del do-file) y ejecutar `scripts/03_modelar.do`. Genera las tablas en `output/tablas/` y el log en `output/modelo_hito2.log`.
4. Presentación: abrir `presentacion.qmd` y hacer *Render*. Lee `data/processed/datos_limpios.csv` y genera `presentacion.html`.
5. Informe: `informe.tex` se compila en Overleaf, con las carpetas `figuras/` y `tablas/` subidas desde `output/figuras/` y `output/tablas/` de este repositorio. El resultado compilado está en `informe.pdf`.

## Estructura
```
proyecto-final/
├── data/
│   ├── raw/                  ← originales, sin editar
│   │   ├── cobre_mensual.xlsx
│   │   └── dolar_obs_mensual.xlsx
│   └── processed/            ← lo que generan los scripts
├── scripts/
│   ├── 01_limpiar.R
│   ├── 02_describir.R
│   └── 03_modelar.do
├── output/
│   ├── figuras/
│   ├── tablas/
│   └── modelo_hito2.log
├── informe.tex  →  informe.pdf
├── presentacion.qmd  →  presentacion.html
├── Proyecto_final.Rproj
└── README.md
```

## Limpieza de datos
- Se leyeron las hojas «Cuadro» de ambos archivos, saltando el título y la fila vacía.
- Faltantes y duplicados: No hay valores faltantes ni fechas repetidas en ninguna de las dos series; los 130 meses están completos.
- Se calculó la variación porcentual mensual de cada serie; el primer mes queda sin variación, por lo que el modelo usa 129 observaciones (febrero de 2016 a octubre de 2026).
- Valores extremos: Se mantienen todos los meses, son datos oficiales y movimientos reales del mercado. Como chequeo de robustez, el modelo se estimó también sin julio de 2022.

## Resultados
- Modelo principal (129 meses): Un alza de 1 % en el precio del cobre se asocia con una baja de 0,39 puntos porcentuales en el dólar observado (R² = 0,39). A un dólar cercano a 793 pesos, eso equivale a unos 3 pesos.
- Sin julio de 2022 (128 meses): el coeficiente es −0,36 (R² = 0,34), es decir, el resultado se mantiene.
- El modelo no controla otros factores (por ejemplo, el dólar global o las tasas de interés).
- La salida completa está en `output/modelo_hito2.log`.

## Autor
Paulina Longos Ulloa - 2026-12-03

## Declaración de autoría humana y uso de tecnologías digitales emergentes
- Integrantes y responsabilidades: Paulina Longos Ulloa, responsabilidades (Realización de todo el proyecto ya que es individual)
- Herramienta(s) de IA utilizada(s): Claude 
- Para qué se usaron: Orientación sobre la estructura de la propuesta, alternativas de plan de trabajo, redacción y revisión de cumplimiento de pauta. Para el hito 2: Correción y revisión de códigos, redacción y revisión de ortografía de las interpretaciones. Para el hito 4: Consultas y revisión de códigos, consultas sobre LaTeX y Quarto, redacción de interpretaciones y revisión de cumplimiento de pauta.
- Qué hizo el equipo: Elegí la fuente y la pregunta, descargué y abrí los datos para revisarlos, redacté la propuesta, definí el plan de trabajo y corrí y revisé los scripts y los resultados.
- Verificación: confirmamos que entendemos y podemos explicar todo lo que entregamos, incluido cada línea de código.




## Declaración de autoría humana y uso de tecnologías digitales emergentes
- Integrantes y responsabilidades: Paulina Longos Ulloa, responsabilidades (realización de todo el proyecto, ya que es individual).
- Herramienta(s) de IA utilizada(s): Claude.
- Para qué se usaron: orientación sobre la estructura de la propuesta, alternativas de plan de trabajo, redacción y revisión de cumplimiento de pauta. Para el hito 2: corrección y revisión de códigos, redacción y revisión de ortografía de las interpretaciones. Para el hito 4: consultas y revisión de códigos, consultas sobre LaTeX y Quarto, redacción de interpretaciones y revisión de cumplimiento de pauta.
- Qué hice yo: elegí la fuente y la pregunta, descargué y abrí los datos, redacté la propuesta, definí el plan de trabajo y corrí y revisé los scripts y los resultados.
- Verificación: confirmo que entiendo y puedo explicar todo lo que entrego, incluido cada línea de código, y que las cifras del informe y la presentación coinciden con las que salen al correr los scripts.



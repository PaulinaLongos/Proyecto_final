* Autor: Paulina Longos Ulloa
* Fecha: 2026-12-03
* Objetivo: Estimar la asociación entre la variación mensual del cobre y la variación mensual del dólar.

version 14
clear all
set more off
pwd

* Se crea la carpeta output por si no existe todavia
capture mkdir "output" 

capture log close
log using "output/modelo_hito2.log", replace text

import delimited "data/processed/datos_limpios.csv", clear varnames(1) encoding("utf-8")

describe
summarize var_cobre var_dolar

regress var_dolar var_cobre

*Cuando el cobre sube un 1% en un mes, el dólar tiende a bajar un 0,39% durante ese mismo mes, esto coincide con lo que esperaba en la hipótesis ya que la relación es negativa.
* Si el dólar está cerca de su promedio (793 pesos) una baja de 0,39% equivale a unos 3 pesos por cada 1% que sube el cobre, por lo tanto si el cobre sube un 10%, el dólar bajaría aproximadamente 31 pesos.
* El intervalo de confianza (IC) no incluye el cero y el estadístico t es -9,1, lo que muestra que la relación es estadísticamente significativa, su tamaño no es menor aunque no es determinante, el R² de 0,39 indica que gran parte del movimiento del dólar se explica por otros factores.
* El R² = 0,39 significa que el cobre se asocia con cerca del 39 % de los cambios mensuales del dólar mientras que el otro 61% se debe a factores que el modelo no considera, un R² bajo es normal en datos económicos y sociales.
* Constante (0,68): representa el cambio promedio del dólar cuando el precio del cobre no cambia.

* Tabla de resultados 
capture which esttab
if _rc != 0 {
    ssc install estout
}
capture mkdir "output"
capture mkdir "output/tablas"

label variable var_cobre "Variación mensual del cobre"
label variable var_dolar "Variación mensual del dólar"

regress var_dolar var_cobre
estimates store m1

esttab m1 using "output/tablas/modelo_principal.tex", ///
    replace booktabs label se b(3) se(3) ///
    nomtitles nonotes ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    stats(N r2, labels("Observaciones" "R2") fmt(%9.0f %5.3f))

* Robustez: sin julio de 2022
regress var_dolar var_cobre if fecha != "2022-07-01"
estimates store m2

esttab m1 m2 using "output/tablas/modelo_robustez.tex", ///
    replace booktabs label se b(3) se(3) ///
    nomtitles nonotes ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    stats(N r2, labels("Observaciones" "R2") fmt(%9.0f %5.3f))
	
log close
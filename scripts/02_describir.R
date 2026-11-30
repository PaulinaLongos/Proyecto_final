# Autor: Paulina Longos Ulloa
# Fecha: 2026-12-03
# Objetivo: Descriptivos y figuras del proyecto final (cobre y dólar).

library(dplyr)
library(ggplot2)

# Datos limpios de 01_limpiar.R
datos <- read.csv("data/processed/datos_limpios.csv")
datos$fecha <- as.Date(datos$fecha)  # Se trasforma de texto a fecha

# Carpeta de salida (carpeta para guardar las figuras)
dir.create("output/figuras", recursive = TRUE, showWarnings = FALSE) 

# Figura 1: Dispersión de las variaciones mensuales con recta de regresión
f1 <- ggplot(datos, aes(x = var_cobre, y = var_dolar)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Los meses en que sube el cobre, el dólar tiende a bajar",
       x = "Variación mensual del precio del cobre (%)",
       y = "Variación mensual del dólar observado (%)",
       caption = "Fuente: Banco Central de Chile, BDE. Febrero 2016 a octubre 2026 (129 meses).") +
  theme_minimal() +
  theme(panel.grid.minor = element_blank(),
        panel.grid.major.x = element_blank())

f1

ggsave("output/figuras/f1_dispersion.png", f1, width = 7, height = 5, dpi = 300)
ggsave("output/figuras/f1_dispersion.pdf", f1, width = 7, height = 5)

# Figura 2: Variaciones mensuales del cobre y del dólar en el tiempo
f2 <- ggplot(datos, aes(x = fecha)) +
  geom_line(aes(y = var_cobre, color = "Cobre"),linewidth = 0.6) +
  geom_line(aes(y = var_dolar, color = "Dólar"),linewidth = 0.6) +
  labs(title = "Mes a mes, el cobre varía más que el dólar",
       x = "Año",
       y = "Variación mensual (%)",
       color = NULL,
       caption = "Fuente: Banco Central de Chile, BDE. Febrero 2016 a octubre 2026 (129 meses).") +
  theme_minimal() +
  theme(panel.grid.minor = element_blank(),
        panel.grid.major.x = element_blank())

f2

ggsave("output/figuras/f2_series.png", f2, width = 8, height = 5, dpi = 300)
ggsave("output/figuras/f2_series.pdf", f2, width = 8, height = 5)


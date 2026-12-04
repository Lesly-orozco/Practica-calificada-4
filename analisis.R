# ============================================
# PRACTICA CALIFICADA
# SISTEMATIZACION Y METODOS ESTADISTICOS
# Analisis de horas de practica y puntaje
# ============================================

# 1. Crear carpeta de resultados
dir.create("resultados", showWarnings = FALSE)

# 2. Importar datos
datos <- read.csv(
  "datos/practica.csv",
  na.strings = "NA",
  stringsAsFactors = FALSE
)

# 3. Verificar los datos
cat("REGISTROS RECIBIDOS:", nrow(datos), "\n")

stopifnot(
  all(c("id", "horas", "puntaje") %in% names(datos)),
  !anyDuplicated(datos$id),
  all(datos$horas >= 0, na.rm = TRUE),
  all(datos$puntaje >= 0 & datos$puntaje <= 20, na.rm = TRUE)
)

cat("Columnas y rangos verificados correctamente.\n")

# 4. Identificar registros completos
completos <- complete.cases(datos[, c("horas", "puntaje")])
datos_analisis <- datos[completos, ]

cat("REGISTROS ANALIZADOS:", nrow(datos_analisis), "\n")
cat("REGISTROS EXCLUIDOS:", sum(!completos), "\n")
cat("REGISTRO EXCLUIDO:",
    paste(datos$id[!completos], collapse = ", "), "\n")

# 5. Estadistica descriptiva
resumen <- data.frame(
  Variable = c("Horas", "Puntaje"),
  N = c(
    length(datos_analisis$horas),
    length(datos_analisis$puntaje)
  ),
  Media = c(
    mean(datos_analisis$horas),
    mean(datos_analisis$puntaje)
  ),
  Desviacion_estandar = c(
    sd(datos_analisis$horas),
    sd(datos_analisis$puntaje)
  )
)

print(resumen)

write.csv(
  resumen,
  "resultados/resumen.csv",
  row.names = FALSE
)

# 6. Grafico de dispersion
png(
  "resultados/dispersion.png",
  width = 1200,
  height = 900,
  res = 150
)

plot(
  datos_analisis$horas,
  datos_analisis$puntaje,
  main = "Horas de practica y puntaje de estadistica",
  xlab = "Horas semanales de practica con R",
  ylab = "Puntaje de estadistica (sobre 20)",
  pch = 19,
  col = "purple"
)

abline(
  lm(puntaje ~ horas, data = datos_analisis),
  col = "blue",
  lwd = 2
)

dev.off()

# 7. Correlacion de Pearson
prueba <- cor.test(
  datos_analisis$horas,
  datos_analisis$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

print(prueba)

# 8. Guardar resultados de correlacion
resultado <- capture.output({
  cat("CORRELACION DE PEARSON\n\n")
  cat("Registros recibidos:", nrow(datos), "\n")
  cat("Registros analizados:", nrow(datos_analisis), "\n")
  cat("Registro excluido:",
      paste(datos$id[!completos], collapse = ", "), "\n\n")
  
  cat("N:", nrow(datos_analisis), "\n")
  cat("Coeficiente r:", unname(prueba$estimate), "\n")
  cat("Valor p:", prueba$p.value, "\n")
  cat("Intervalo de confianza del 95%:\n")
  print(prueba$conf.int)
  
  cat("\nDecision estadistica:\n")
  if (prueba$p.value < 0.05) {
    cat("Se rechaza la hipotesis nula.\n")
    cat("Existe evidencia de asociacion lineal significativa.\n")
  } else {
    cat("No se rechaza la hipotesis nula.\n")
    cat("No existe evidencia suficiente de asociacion lineal significativa.\n")
  }
})

writeLines(resultado, "resultados/correlacion.txt")

# 9. Guardar informacion de la sesion
writeLines(
  capture.output(sessionInfo()),
  "resultados/sesion.txt"
)

cat("\nANALISIS COMPLETADO CORRECTAMENTE.\n")
cat("Se generaron los cuatro archivos solicitados.\n")
list.files("resultados")
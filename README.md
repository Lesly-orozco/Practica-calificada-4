# Practica-calificada-4
Sistematización y Métodos Estadísticos

1. Descripción del proyecto

El presente proyecto tiene como finalidad analizar la relación entre las horas semanales de práctica con el programa R y el puntaje obtenido en estadística por un grupo de 11 registros. Para ello, se desarrolló un procedimiento de sistematización, verificación y análisis de datos utilizando el lenguaje de programación R.

El trabajo permite aplicar herramientas de estadística descriptiva e inferencial, así como utilizar Git y GitHub para organizar, documentar y conservar un análisis estadístico reproducible.

2. Objetivo del análisis

Evaluar la asociación lineal entre las horas semanales de práctica con R y el puntaje de estadística mediante el coeficiente de correlación de Pearson, considerando un nivel de significancia de 0.05 y un intervalo de confianza del 95 %.

3. Descripción de los datos

La base de datos contiene 11 registros y tres variables:

ID: identificador de cada registro.

Horas: cantidad de horas semanales de práctica con R.

Puntaje: calificación obtenida en estadística, en una escala de 0 a 20.

Durante la revisión se identificó un valor faltante en el puntaje correspondiente al registro E11. Por este motivo, se conservaron los 11 registros en la base original, pero se utilizaron 10 observaciones completas para realizar el análisis de correlación.

4. Organización del repositorio

El proyecto se encuentra organizado de la siguiente manera:

analisis.R: contiene el código principal para importar, verificar y analizar los datos.

datos/practica.csv: almacena la base de datos original.

resultados/resumen.csv: contiene los resultados de estadística descriptiva.

resultados/dispersion.png: presenta el gráfico de dispersión de las variables.

resultados/correlacion.txt: almacena los resultados de la correlación de Pearson.

resultados/sesion.txt: registra la información del entorno y la versión de R utilizada.

README.md: contiene la descripción y documentación del proyecto.

.gitignore: establece los archivos que Git debe excluir del seguimiento.

5. Procedimiento metodológico

El análisis se desarrolló mediante las siguientes etapas:

5.1. Importación de datos

Se importó el archivo practica.csv desde la carpeta datos, utilizando una ruta relativa para facilitar la ejecución del proyecto en otros equipos.

5.2. Verificación y validación

Se comprobó la estructura de la base de datos, la presencia de las variables requeridas, la unicidad de los identificadores y los rangos de los valores registrados.

5.3. Tratamiento de datos faltantes

Se identificó un valor faltante en el puntaje del registro E11. Este registro se mantuvo en la base original, pero se excluyó del análisis estadístico por no contar con ambas variables completas.

5.4. Análisis estadístico

Se calcularon la media y la desviación estándar de las horas de práctica y los puntajes. Posteriormente, se elaboró un gráfico de dispersión y se aplicó la correlación de Pearson, con una prueba bilateral y un intervalo de confianza del 95 %.

6. Resultados e interpretación

Se analizaron 10 observaciones completas de los 11 registros disponibles. Los principales resultados fueron:

Correlación de Pearson (r): 0.9406.

Valor p: 0.0000508.

Intervalo de confianza del 95 %: 0.7625 a 0.9862.

El coeficiente obtenido indica una asociación lineal positiva y fuerte entre las horas semanales de práctica con R y el puntaje de estadística. Asimismo, el valor p es inferior al nivel de significancia establecido (0.05), por lo que se rechaza la hipótesis nula de ausencia de correlación lineal.

En consecuencia, los resultados proporcionan evidencia estadística de una asociación entre ambas variables. Sin embargo, esta relación no demuestra causalidad, es decir, no permite afirmar que el aumento de horas de práctica sea necesariamente la causa de un mayor puntaje.

7. Reproducibilidad del análisis

Para reproducir el procedimiento se requiere tener instalado R y clonar o descargar el repositorio de GitHub.

Una vez abierto el proyecto en RStudio, se debe ejecutar el archivo principal mediante:

source("analisis.R")

El script importa los datos originales, realiza las verificaciones, desarrolla el análisis estadístico y genera automáticamente los archivos correspondientes en la carpeta resultados.

8. Control de versiones

Se utilizó Git para registrar los cambios realizados en el proyecto y GitHub como repositorio remoto para almacenar y compartir los archivos. Se realizó un primer commit con los datos y resultados del análisis, seguido de su envío mediante Push a la rama principal.

9. Autora

Lesly-Orozco-Torres

Práctica Calificada 4
Curso: Sistematización y Métodos Estadísticos

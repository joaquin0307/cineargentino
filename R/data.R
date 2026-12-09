#' Películas estrenadas en Argentina en 2026
#'
#' Películas estrenadas en Argentina durante 2026, con la cantidad de
#' entradas vendidas y la recaudación de cada una.
#'
#' @format Un data frame con 140 filas y 6 columnas:
#' \describe{
#'   \item{codigo}{Código de la película.}
#'   \item{titulo}{Título de la película.}
#'   \item{fecha_estreno}{Fecha de estreno.}
#'   \item{origen}{Origen de la película: "Nacional", "Extranjera" u "Otros"
#'     (coproducciones y películas sin dato de origen).}
#'   \item{entradas}{Cantidad de entradas vendidas.}
#'   \item{recaudacion}{Recaudación en pesos.}
#' }
#' @source Datos simulados para el simulacro, con la estructura de los datos de
#'   cine de Datos Argentina (<https://datos.gob.ar/>). El procesamiento está en
#'   `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(peliculas)
"peliculas"

#' Salas de cine y espectadores por mes
#'
#' Evolución mensual de la cantidad de salas de cine en Argentina y de sus
#' espectadores, entre enero de 2017 y septiembre de 2026. Los meses de abril a
#' octubre de 2020 no tienen datos (cierre de salas por la pandemia) y figuran
#' como `NA`.
#'
#' @format Un data frame con 117 filas y 4 columnas:
#' \describe{
#'   \item{fecha}{Primer día del mes.}
#'   \item{salas}{Cantidad de salas de cine.}
#'   \item{espectadores}{Cantidad de espectadores en el mes.}
#'   \item{espectadores_sala}{Espectadores por sala (redondeado).}
#' }
#' @source Datos simulados para el simulacro, con la estructura de los datos de
#'   cine de Datos Argentina (<https://datos.gob.ar/>). El procesamiento está en
#'   `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(salas)
"salas"

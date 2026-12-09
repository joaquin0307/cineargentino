#' Películas más vistas
#'
#' Devuelve las películas con más entradas vendidas. Se puede filtrar por
#' origen.
#'
#' @param datos Un data frame con la estructura de [peliculas].
#' @param n Cantidad de películas a devolver (un número mayor o igual a 1).
#'   Por defecto 5.
#' @param tipo_origen Origen de las películas a incluir: `"Nacional"`,
#'   `"Extranjera"` u `"Otros"`. Si es `NULL` (por defecto), incluye todas.
#'
#' @return Un data frame con las columnas `titulo`, `origen`, `fecha_estreno`,
#'   `entradas` y `recaudacion`, ordenado de mayor a menor cantidad de
#'   entradas.
#'
#' @examples
#' top_peliculas(peliculas)
#' top_peliculas(peliculas, n = 3, tipo_origen = "Nacional")
#'
#' @export
top_peliculas <- function(datos, n = 5, tipo_origen = NULL) {

  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  if (!is.numeric(n) || length(n) != 1 || n < 1) {
    cli::cli_abort(c(
      "{.arg n} debe ser un n\u00famero mayor o igual a 1.",
      "x" = "Recibi\u00f3 {.val {n}}."
    ))
  }

  if (!is.null(tipo_origen) &&
      !tipo_origen %in% c("Nacional", "Extranjera", "Otros")) {
    cli::cli_abort(c(
      "{.arg tipo_origen} debe ser {.val Nacional}, {.val Extranjera} u {.val Otros}.",
      "x" = "Recibi\u00f3 {.val {tipo_origen}}."
    ))
  }

  if (!is.null(tipo_origen)) {
    datos <- datos |>
      dplyr::filter(origen == tipo_origen)
  }

  datos |>
    dplyr::arrange(dplyr::desc(entradas)) |>
    dplyr::slice_head(n = n) |>
    dplyr::select(titulo, origen, fecha_estreno, entradas, recaudacion)
}

#' Cuota de mercado por origen
#'
#' Calcula qué porcentaje de las entradas vendidas (o de la recaudación)
#' corresponde a cada origen de las películas.
#'
#' @param datos Un data frame con la estructura de [peliculas]. Tiene que tener
#'   la columna `origen` y la columna indicada en `variable`.
#' @param variable Variable con la que se calcula la cuota: `"entradas"` (por
#'   defecto) o `"recaudacion"`.
#'
#' @return Un data frame con las columnas `origen`, `total` y `cuota` (en
#'   porcentaje), ordenado de mayor a menor cuota.
#'
#' @examples
#' cuota_origen(peliculas)
#' cuota_origen(peliculas, variable = "recaudacion")
#'
#' @export
cuota_origen <- function(datos, variable = "entradas") {
  # Problema 1 (resuelto): validación de argumentos
  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  if (length(variable) != 1 || !variable %in% c("entradas", "recaudacion")) {
    cli::cli_abort(c(
      "{.arg variable} debe ser {.val entradas} o {.val recaudacion}.",
      "x" = "Recibi\u00f3 {.val {variable}}."
    ))
  }

  columnas <- c("origen", variable)
  if (!all(columnas %in% names(datos))) {
    cli::cli_abort(c(
      "A {.arg datos} le faltan columnas.",
      "i" = "Tiene que tener las columnas {.field {columnas}}."
    ))
  }

  # Problema 2 (resuelto): agrupa por origen antes de sumar
  if (variable == "entradas") {
    resultado <- datos |>
      dplyr::group_by(origen) |>
      dplyr::summarise(total = sum(entradas, na.rm = TRUE))
  } else {
    resultado <- datos |>
      dplyr::group_by(origen) |>
      dplyr::summarise(total = sum(recaudacion, na.rm = TRUE))
  }

  # Problema 3 (resuelto): divide por el total y lo expresa como porcentaje
  resultado <- resultado |>
    dplyr::mutate(cuota = total / sum(total) * 100)

  # Problema 4 (resuelto): ordena de mayor a menor cuota
  resultado |>
    dplyr::arrange(dplyr::desc(cuota))
}

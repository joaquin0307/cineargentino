#' Cuota por origen
#'
#' Calcula la cuota de mercado de cada origen.
#'
#' @param datos datos
#' @param variable variable
#'
#' @examples
#' cuota_origen(peliculas)
#'
#' @export
cuota_origen <- function(datos, variable = "entradas") {
  # Problema 1: no hay validación de argumentos (datos, columnas necesarias
  # y que variable sea "entradas" o "recaudacion")

  if (variable == "entradas") {
    resultado <- datos |>
      # Problema 2: no agrupa por origen, por eso devuelve un único total
      dplyr::summarise(total = sum(entradas))
  } else {
    resultado <- datos |>
      dplyr::summarise(total = sum(recaudacion))
  }

  # Problema 3: la cuota está mal calculada, divide por el máximo en lugar
  # de dividir por el total (y debería expresarse como porcentaje)
  resultado <- resultado |>
    dplyr::mutate(cuota = total / max(total))

  # Problema 4: no ordena el resultado de mayor a menor cuota
  resultado
}

top_peliculas <- function(datos, n = 5, tipo_origen = NULL) {

  if (!is.data.frame(datos)) {
    stop("'datos' debe ser un data.frame.")
  }

  if (!is.numeric(n) || length(n) != 1 || n < 1) {
    stop("'n' debe ser un numero mayor o igual a 1.")
  }

  if (!is.null(tipo_origen) &&
      !tipo_origen %in% c("Nacional", "Extranjera", "Otros")) {
    stop("'tipo_origen' debe ser 'Nacional', 'Extranjera' u 'Otros'.")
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

# Proceso de datos -----------------------------------------------------------
# Crea los datasets `peliculas` y `salas` a partir de los archivos originales
# de la carpeta data_raw y los agrega al paquete.
#
# Se corre una sola vez, desde la carpeta del proyecto:
# source("data_raw/proceso_datos.R")

# 1. Películas ------------------------------------------------------------------
peliculas_crudo <- readr::read_csv("data_raw/peliculas.csv", show_col_types = FALSE)

# Revisamos las etiquetas de origen del archivo original:
# dplyr::count(peliculas_crudo, origen)
# Aparecen "NACIONAL", "Nacional", "nacional " (con un espacio al final),
# "EXTRANJERA", "Extranjera", "COPRODUCCION" y "S/D" (sin dato).
# Recodificamos: las variantes de nacional -> "Nacional", las de extranjera ->
# "Extranjera", y coproducciones y sin dato -> "Otros".
peliculas <- peliculas_crudo |>
  dplyr::mutate(
    fecha_estreno = lubridate::dmy(fecha_estreno),
    origen = dplyr::case_when(
      origen %in% c("NACIONAL", "Nacional", "nacional ") ~ "Nacional",
      origen %in% c("EXTRANJERA", "Extranjera") ~ "Extranjera",
      TRUE ~ "Otros"
    ),
    entradas_vendidas = as.integer(entradas_vendidas),
    recaudacion_pesos = as.numeric(recaudacion_pesos)
  ) |>
  dplyr::select(
    codigo = codigo_pelicula,
    titulo,
    fecha_estreno,
    origen,
    entradas = entradas_vendidas,
    recaudacion = recaudacion_pesos
  )

# 2. Salas ----------------------------------------------------------------------
salas_crudo <- readr::read_csv("data_raw/salas-cine.csv", show_col_types = FALSE)

# Datos faltantes: los meses de abril a octubre de 2020 (2020-04-01 a
# 2020-10-01) no tienen datos en ninguna columna. Coinciden con el cierre de
# las salas de cine por la pandemia de COVID-19. Quedan como NA.
# Lo revisamos con: dplyr::filter(salas_crudo, is.na(salas_cine))
salas <- salas_crudo |>
  dplyr::mutate(
    fecha = as.Date(indice_tiempo),
    salas = as.integer(salas_cine),
    espectadores = as.integer(espectadores_cine),
    # En el original tiene decimales: lo redondeamos para que sea entero
    espectadores_sala = as.integer(round(espectadores_por_sala))
  ) |>
  dplyr::select(fecha, salas, espectadores, espectadores_sala)

# 3. Agregar los datasets al paquete ---------------------------------------------
usethis::use_data(peliculas, salas, overwrite = TRUE)

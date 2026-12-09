datos_prueba <- data.frame(
  origen = c("Nacional", "Nacional", "Extranjera"),
  entradas = c(10, 30, 60),
  recaudacion = c(100, 100, 800)
)

test_that("calcula bien la cuota por entradas y por recaudación", {
  por_entradas <- cuota_origen(datos_prueba)
  expect_equal(por_entradas$origen, c("Extranjera", "Nacional"))
  expect_equal(por_entradas$cuota, c(60, 40))

  por_recaudacion <- cuota_origen(datos_prueba, variable = "recaudacion")
  expect_equal(por_recaudacion$cuota, c(80, 20))
})

test_that("las cuotas suman 100 y tiene las columnas esperadas", {
  resultado <- cuota_origen(peliculas)
  expect_s3_class(resultado, "data.frame")
  expect_named(resultado, c("origen", "total", "cuota"))
  expect_equal(sum(resultado$cuota), 100)
})

test_that("da error con argumentos incorrectos", {
  expect_error(cuota_origen("peliculas"), "data frame")
  expect_error(cuota_origen(datos_prueba, variable = "otra"), "entradas")
  expect_error(cuota_origen(datos_prueba[, c("origen", "entradas")], variable = "recaudacion"),
               "faltan columnas")
})

test_that("devuelve n películas ordenadas por entradas", {
  resultado <- top_peliculas(peliculas, n = 3)
  expect_s3_class(resultado, "data.frame")
  expect_equal(nrow(resultado), 3)
  expect_true(all(diff(resultado$entradas) <= 0))
})

test_that("filtra por origen", {
  resultado <- top_peliculas(peliculas, n = 3, tipo_origen = "Nacional")
  expect_true(all(resultado$origen == "Nacional"))
  expect_named(resultado, c("titulo", "origen", "fecha_estreno", "entradas", "recaudacion"))
})

test_that("da error con argumentos incorrectos", {
  expect_error(top_peliculas("peliculas"), "data frame")
  expect_error(top_peliculas(peliculas, n = 0), "mayor o igual a 1")
  expect_error(top_peliculas(peliculas, tipo_origen = "Argentina"), "Nacional")
})

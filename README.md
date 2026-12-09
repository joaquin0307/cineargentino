
<!-- README.md se genera a partir de README.Rmd. Editar este archivo. -->

# cineargentino

<!-- badges: start -->

[![R-CMD-check](https://github.com/joaquin0307/cineargentino/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/joaquin0307/cineargentino/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`cineargentino` es un paquete de R para analizar el cine en Argentina.
Incluye dos conjuntos de datos, `peliculas` (películas estrenadas en
2026) y `salas` (evolución mensual de salas y espectadores), y dos
funciones:

| Función | Qué hace |
|----|----|
| `cuota_origen()` | Calcula la cuota de mercado de cada origen, por entradas o por recaudación. |
| `top_peliculas()` | Devuelve las películas con más entradas vendidas, con opción de filtrar por origen. |

## Instalación

Se puede instalar la versión en desarrollo desde GitHub:

``` r
# install.packages("devtools")
devtools::install_github("joaquin0307/cineargentino")
```

## Ejemplos rápidos

``` r
library(cineargentino)
```

Cuota de mercado de cada origen según las entradas vendidas:

``` r
cuota_origen(peliculas)
#> # A tibble: 3 × 3
#>   origen       total cuota
#>   <chr>        <int> <dbl>
#> 1 Extranjera 4003446 74.4 
#> 2 Nacional   1173424 21.8 
#> 3 Otros       203168  3.78
```

Las 3 películas más vistas de 2026:

``` r
top_peliculas(peliculas, n = 3)
#> # A tibble: 3 × 5
#>   titulo                   origen     fecha_estreno entradas recaudacion
#>   <chr>                    <chr>      <date>           <int>       <dbl>
#> 1 Los hermanos de nadie    Extranjera 2026-07-02      583486 4379575655.
#> 2 La promesa de cristal    Extranjera 2026-08-20      407155 2209616081.
#> 3 La estación de los otros Extranjera 2026-08-20      342757 1789655601.
```

Para un ejemplo más completo, ver la viñeta:
`vignette("cine_argentino", package = "cineargentino")`.

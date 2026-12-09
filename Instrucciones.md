# Final (SIMULACRO)

> Simulacro armado a partir de la consigna del primer llamado (noviembre de 2026).
> Los datos de `data_raw` son **simulados** para practicar: tienen la misma
> estructura y las mismas dificultades que los originales de Datos Argentina,
> pero los valores y los títulos son inventados.

## Indicaciones generales

1.  El examen es individual.
2.  Debes completar el examen en un máximo de 120 minutos.
3.  Podés utilizar cualquier libro, recurso en línea o código antiguo
    durante este examen, pero **no** puedes comunicarte con ninguna persona
    que no sean tus docentes.
4.  Debes usar las funciones que vimos en clase, en el libro de la
    materia y en los ejercicios, siguiendo los consejos vistos en clase.
5.  Si usás funciones que **no vimos en clase o en el libro**, agregá antes
    del chunk de código una breve explicación de por qué las elegiste
    (por ejemplo, por qué son una mejor opción que las vistas en clase y el link
    del recurso de donde las obtuviste).
6.  Si usaste un LLM para generar alguna parte del código, incorporá el link a
    la sesión correspondiente (todos los LLMs permiten compartir sus chats y sesiones).

## Instrucciones para trabajar

1.  Vamos a utilizar GitHub para manejar el examen.
2.  Abrí el proyecto de RStudio y seguí las instrucciones en este archivo.
3.  Tendrás que *hacer commit y push para que tus cambios sean enviados a
    GitHub.* Te sugerimos hacer commits con cambios pequeños
    (en vez de 1 único commit al final) ya que esto *es parte de lo que
    evaluamos*.
4.  Copiá el SHA del último commit.

## Instrucciones para completar ESTE examen final

El objetivo es realizar cálculos y reportes sobre el cine en Argentina:
las películas estrenadas en 2026 y la evolución mensual de las salas
cinematográficas y sus espectadores.

El paquete está sin terminar. Tiene dos funciones sin tests y sin un
manejo de errores adecuado (una de ellas ni siquiera calcula bien). Además su
documentación es muy pobre y le faltan los conjuntos de datos para dar una
mejor experiencia de usuario.

Para aprobar este examen final, debés completar los siguientes
ejercicios dentro de este paquete:

### Ejercicio 1: Conjuntos de datos

Generar los **dos** conjuntos de datos que se incorporarán al paquete y con los
cuales se escribirán los ejemplos y la documentación. En la carpeta `data_raw`
tenés dos archivos CSV:

-   `peliculas.csv`: una fila por película estrenada en 2026, con sus entradas
    vendidas y su recaudación (en pesos).
-   `salas-cine.csv`: una fila por mes, con la cantidad de salas, de
    espectadores y de espectadores por sala.

Tengan en cuenta las siguientes indicaciones:

1.1. Leer los archivos y generar el dataset `peliculas` con estas columnas, con
estos nombres y tipos:

* `codigo`: Código de la película (texto)
* `titulo`: Título (texto)
* `fecha_estreno`: Fecha de estreno (fecha)
* `origen`: Origen de la película (texto)
* `entradas`: Cantidad de entradas vendidas (numérico entero)
* `recaudacion`: Recaudación en pesos (numérico decimal)

La columna `origen` debe tener solamente estos valores: `"Nacional"`,
`"Extranjera"` y `"Otros"` (el archivo original usa otras etiquetas,
revisalas y recodificalas).

1.2. Leer el archivo y generar el dataset `salas` con estas columnas, con estos
nombres y tipos:

* `fecha`: Primer día del mes (fecha)
* `salas`: Cantidad de salas (numérico entero)
* `espectadores`: Cantidad de espectadores en el mes (numérico entero)
* `espectadores_sala`: Espectadores por sala (numérico entero)

Los datos faltantes deben quedar como `NA`, pero revisá en qué meses ocurren y dejá un comentario en el código.

1.3. Guardá el código que usaste para procesar los datos en el archivo
`data_raw/proceso_datos.R`. Ese código debe terminar agregando ambos datasets
al paquete.

1.4. Documentá los dos datasets en un archivo llamado `data.R`. Incluí la descripción de cada columna y la fuente.

### Ejercicio 2: Funciones

2.1. Modificar la función `cuota_origen()` para arreglar los cuatro problemas
mencionados en los comentarios del archivo donde se encuentra definida.

2.2. Modernizar el manejo de errores de la función `top_peliculas()`.

2.3. Escribir tests para las 2 funciones. Cada función debe tener al
menos 2 expectativas de diferente tipo.

### Ejercicio 3: Documentación

3.1. Completar la documentación de todas las funciones.

3.2. Agregar o arreglar ejemplos de uso en todas las funciones. Alguno de los
ejemplos debe utilizar los conjuntos de datos del paquete.

3.3. **Completar el código faltante en la viñeta del paquete
(`vignettes/cine_argentino.Rmd`) de acuerdo a la explicación de los ejemplos
presentes en el archivo.**

3.4. Agregar y completar el archivo README con instrucciones de
instalación, y un ejemplo rápido de cada función utilizando uno de los conjuntos de datos
creados.

### Ejercicio 4: Paquete

4.1. Completar el archivo DESCRIPTION del paquete siguiendo las buenas
prácticas vistas en la materia (incluyendo las dependencias y la licencia).

4.2. Asegurarse de que el paquete pase todas las revisiones de R CMD check
**sin errores, warnings o notas**.

4.3. Agrega un GitHub Action que permita chequear los R CMD Check cuando envíes cambios a tu repositorio remoto y completa el README con la etiqueta correspondiente.

4.4. Entregar el paquete completo con todas las modificaciones
realizadas. El paquete debe estar listo para ser instalado y utilizado
por otros usuarios. Asegurarse de que todas las funciones, tests y
documentación estén correctamente escritos y funcionando.

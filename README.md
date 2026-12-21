# Buscador de películas para iPhone

Versión iOS en Swift de la [app Android](https://github.com/flucxconsulting-source/BuscadorDePeliculas) de la práctica IFCD37.

Abre `BuscaPelis-iOS.xcodeproj` en Xcode y ejecuta el esquema `BuscaPelis-iOS` en un iPhone o simulador con conexión a Internet. Las dos pantallas, la celda personalizada, sus conexiones y el segue se pueden editar en `Main.storyboard`.

Escribe un título y pulsa **Buscar**. La lista muestra título, año y póster. Al seleccionar una película, el segue pasa su `imdbID` a la segunda pantalla, que consulta OMDb y muestra título, año, póster, sinopsis, duración, director, género y país.

La app usa `URLSession` para las dos peticiones HTTPS, modelos `Decodable` y una extensión de `UIImageView` para los pósteres. La clave OMDb proporcionada para esta entrega académica está incluida en `OMDbService.swift` para que el proyecto funcione sin configuración adicional.

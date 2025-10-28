import wollok.game.*
import personaje.*
import juego.*

object contadorManzanas{
    var property position = game.at(-game.width() + 20 ,alturaJuego -8)
    method image() = "manzanaContador.png"
    method text() = pony.cantidadManzanas().toString()
    method textColor() = "FFFFFF"
}
object contadorHerraduras{
    var property position = game.at(-game.width() + 10, alturaJuego -8)
    method image() = "herraduraContador.png"
    method text() = pony.cantidadHerraduras().toString()
    method textColor() = "FFFFFF"
}
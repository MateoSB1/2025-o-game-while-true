import wollok.game.*
import personaje.*
import juego.*
class Contador{
    const property position
    const property imagen
    const property obtenerTexto  
    
    method image() = imagen
    method text() = obtenerTexto.apply().toString()
    method textColor() = "FFFFFF"
}
const contadorManzanas = new Contador(
    position = game.at(-game.width() + 20, alturaJuego - 7),
    imagen = "manzanaContador.png",
    obtenerTexto = { pony.cantidadManzanas() }
)

const contadorHerraduras = new Contador(
    position = game.at(-game.width() + 10, alturaJuego - 7),
    imagen = "herraduraContador.png",
    obtenerTexto = { pony.cantidadHerraduras() }
)
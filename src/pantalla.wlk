import wollok.game.*
import juego.* 
import personaje.*
class Pantalla{
    method position() = game.at((anchoJuego / 2  )-20, alturaJuego / 2)
    method text ()
    method textColor() = "FFFF00"
}
object pantallaInicio inherits Pantalla {
    override method text() = "PRESIONE ESPACIO PARA JUGAR"
}

object pantallaFinal inherits Pantalla{
    override method text() = "GAME OVER\nPUNTUACION: " + pony.puntuacion().toString()    
}
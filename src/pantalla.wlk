import wollok.game.*
import juego.* 
import personaje.*
class Pantalla{
    method position() = game.at((anchoJuego / 2  )-20, alturaJuego / 2)
    method text () = "PRESIONE ESPACIO PARA JUGAR"
    method textColor() = "FFFF00"
}
object pantallaInicio inherits Pantalla {
    method image() = "intro.png" 
    override method text() = "" 
    override method position() = game.at((anchoJuego / 2  )-55, (alturaJuego / 5)-5)

}

object pantallaFinal inherits Pantalla{
    override method text() = "GAME OVER\nPUNTUACION: " + pony.puntuacion().toString()    
}
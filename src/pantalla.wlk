import wollok.game.*
import juego.* 
import personaje.*
class Pantalla{
    method position() = game.at((anchoJuego / 2)-20, alturaJuego / 2)
    method text () = "PRESIONE ESPACIO PARA JUGAR"
    method textColor() = "9E6936"
}
object pantallaInicio inherits Pantalla {
    method image() = "intro.png" 
    override method text() = "" 
    override method position() = game.at((anchoJuego / 2  )-55, (alturaJuego / 5)-5)

}

object pantallaFinal inherits Pantalla{
    method image() = "gameOver.png"
    override method text() = "" 
    override method position() = game.at((anchoJuego / 2  )-55, (alturaJuego / 5)-6)
}

object pantallaPuntuacion inherits Pantalla{
    override method text()  = "PUNTUACION: " + pony.puntuacion().toString()
    override method position() = game.at((anchoJuego / 2 )-16, (alturaJuego / 2)-7)
}
import wollok.game.*
import juego.* 
import personaje.*
class Pantalla{
    method image()
    method position()
}
object pantallaInicio inherits Pantalla {
    override method image() = "intro.png" 
    override method position() = game.at((anchoJuego / 2  )-55, (alturaJuego / 5)-5)
}
object pantallaFinal inherits Pantalla{
    override method image() = "gameOver.png" 
    override method position() = game.at((anchoJuego / 2  )-55, (alturaJuego / 5)-6)
}
object pantallaPuntuacion{
    method text()  = "PUNTUACION: " + pony.puntuacion().toString()
    method textColor() = "9E6936"
    method position() = game.at((anchoJuego / 2 )-16, (alturaJuego / 2)-7)
}
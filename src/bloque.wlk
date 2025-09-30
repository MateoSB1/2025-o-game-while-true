import wollok.game.*
object bloque{
    method nombre() = "bloque"
    method image() = self.nombre() + ".png"
    method position() = game.at(50,180)
}

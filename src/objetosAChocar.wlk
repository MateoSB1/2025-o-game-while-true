import wollok.game.*
import mapa.*



class Colisionable{
    var property nombre
    method nombre(name) {
        nombre = name
    } 
    method image() = self.nombre() + ".png" 
    var property position

    method avanzar(paso) {
        self.position(self.position().left(paso))
    }
    
    method posicionAleatoria() {
        const x = (0..499).anyOne()  // Ancho de tu juego
        const y = (10..50).anyOne()  // Rango vertical donde puede aparecer
        return game.at(x, y)
    }
}

class Arbol inherits Colisionable {
    override method nombre() = "arbol" 

}

class Piedra inherits Colisionable() {
    override method nombre() = "piedra" //preguntar como hacer

}

class Montania inherits Colisionable {

    override method nombre() = "montania"

}

const piedra1 = new Piedra(nombre = "piedra", position = game.at(game.xCenter()+200,5))

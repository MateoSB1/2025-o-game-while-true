import wollok.game.*
import mapa.*



class Colisionable{
    
    method nombre() = "colisionable"   // valor por defecto (opcional)
    method image() = self.nombre() + ".png" 
    var property position

    method avanzar(paso) {
        self.position(self.position().left(paso))
    }

      method estaFueraDePantalla(anchoJuego) {
        return self.position().x() < -5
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

class Piedra inherits Colisionable {
    override method nombre() = "piedra"
}

class Montania inherits Colisionable {
    override method nombre() = "montania"

}

class Agua inherits Colisionable {

}

const piedra1 = new Piedra(position = game.at(game.xCenter()+200,5))

object generadorObjetos{
    const tiposObstaculos = [Agua,Arbol,Piedra,Montania]
    const obstaculosActivos = []

    method generar(){
        const tipoAleatorio = tiposObstaculos.anyOne()
        const nuevoObstaculo = new tipoAleatorio(
            position = self.posicionAleatoria()
        )
    }
}




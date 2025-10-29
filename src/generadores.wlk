// Generadores individuales
import wollok.game.*
import objetosAChocar.*
object generadorArbol {
    method generar(posicion) = [new Colisionable(nombre = "arbol", position = posicion)]
}

object generadorPiedra {
    method generar(posicion) = [new Colisionable(nombre = "piedra", position = posicion)]
}

object generadorMontania {
    method generar(posicion) = [
        new Colisionable(nombre = "colisionable", position = game.at(posicion.x(), posicion.y() + 7)),
        new Colisionable(nombre = "montania", position = posicion)
    ]
}

object generadorAgua {
    method generar(posicion) = [new Colisionable(nombre = "agua", position = posicion)]
}

object generadorManzana {
    method generar(posicion) = [new Manzana(nombre = "manzana", position = posicion)]
}

object generadorHerradura {
    method generar(posicion) = [new Herradura(nombre = "herradura", position = posicion)]
}


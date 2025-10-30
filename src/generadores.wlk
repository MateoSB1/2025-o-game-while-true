// Generadores individuales
import wollok.game.*
import objetosAChocar.*
object generadorArbol {
    method generar(posicion) = [new Colisionable(nombre = "arbol", position = posicion, nombreSonido = "wood_sound.wav", volumenCant = 1)]
}

object generadorPiedra {
    method generar(posicion) = [new Colisionable(nombre = "piedra", position = posicion, nombreSonido = "stone_sound.wav", volumenCant = 0.2)]
}

object generadorMontania {
    method generar(posicion) = [
        new Colisionable(nombre = "colisionable", position = game.at(posicion.x(), posicion.y() + 7), nombreSonido ="stone_sound.wav", volumenCant = 0.3),
        new Colisionable(nombre = "montania", position = posicion, nombreSonido ="stone_sound.wav", volumenCant = 0.3)
    ]
}

object generadorAgua {
    method generar(posicion) = [new Colisionable(nombre = "agua", position = posicion, nombreSonido = "splash_sound.mp3", volumenCant = 0.7)]
}

object generadorManzana {
    method generar(posicion) = [new Manzana(nombre = "manzana", position = posicion, nombreSonido ="apple_sound.wav", volumenCant = 1)]
}

object generadorHerradura {
    method generar(posicion) = [new Herradura(nombre = "herradura", position = posicion, nombreSonido ="herradura_sound.wav", volumenCant = 0.5)]
}


// Generadores individuales
import wollok.game.*
import colisionables.*
import juego.*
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

object generadorObjetos {
    const obstaculosActivos = []
        const generadores = [
        generadorArbol,
        generadorArbol,
        generadorArbol,
        generadorPiedra,
        generadorPiedra,
        generadorPiedra,
        generadorMontania,
        generadorMontania,
        generadorMontania,
        generadorAgua,
        generadorAgua,
        generadorAgua,
        generadorManzana,
        generadorHerradura,
        generadorHerradura
    ]
    // Si queremos modificar las probabilidades debemos poner mas generadores
    method generar() {
        const posicion = self.posicionAleatoria()
        const nuevoObstaculo = self.crearObstaculoAleatorio(posicion)
        nuevoObstaculo.forEach({obstaculo => obstaculosActivos.add(obstaculo)})
        return nuevoObstaculo
    }
    
   method crearObstaculoAleatorio(posicion) {
        const generadorElegido = generadores.anyOne()
        return generadorElegido.generar(posicion)
    }
    
    method posicionAleatoria() {
        const x = anchoJuego
        const y = posicionesSenderos.anyOne()
        return game.at(x, y)
    }
    
    method obstaculos() = obstaculosActivos
    method actualizarMovimiento(paso) {
        obstaculosActivos.forEach({ 
            obstaculo => obstaculo.avanzar(paso)
        })
        self.limpiarObstaculosFuera()
    }
    method limpiarObstaculosFuera() {
        const obstaculosFuera = obstaculosActivos.filter({ obstaculo => obstaculo.estaFueraDePantalla()})
        obstaculosFuera.forEach({ obstaculo =>
            game.removeVisual(obstaculo)
            obstaculosActivos.remove(obstaculo)
        })
    }
    method limpiarTodo() {
        obstaculosActivos.forEach({obstaculo => 
            game.removeVisual(obstaculo)
            obstaculosActivos.remove(obstaculo)})
    }
}


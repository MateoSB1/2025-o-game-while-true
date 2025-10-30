import wollok.game.*
import juego.*
import personaje.*
import generadores.*
class Colisionable {
    var property position
    var property  nombre  
    var property nombreSonido = ""
    
    //const sonido = game.sound(nombreSonido)
    const volumenCant = 0
    const sonido = self.configurarSonido()    
    method coleccionable () = false
    method image() = self.nombre() + ".png" 
    method avanzar(paso) {self.position(self.position().left(paso))}
    method estaFueraDePantalla() {return self.position().x() < -5}
    method configurarSonido() {
        const audio = game.sound(nombreSonido)
        audio.volume(volumenCant)  // Usar volume() y configurar aquí
        return audio
    }
    method play() {sonido.play()}
    //method volume(volumenCant){sonido.volumen(volumenCant)}
    method stop() {sonido.stop()}
    
}

class Herradura inherits Colisionable{
    override  method coleccionable() = true
    method mostrar(cantidadHerraduras) = cantidadHerraduras
}

class Manzana inherits Colisionable{
    override  method coleccionable() = true
    method mostrar(cantidadManzanas) = cantidadManzanas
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


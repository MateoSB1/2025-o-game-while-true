import wollok.game.*
import juego.*
import personaje.*
import generadores.*
class Colisionable {
    var property position
    var property  nombre  

    method coleccionable () = false
    method image() = self.nombre() + ".png" 
    method avanzar(paso) {self.position(self.position().left(paso))}
    method estaFueraDePantalla() {return self.position().x() < -5}
    
    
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
        generadorPiedra,
        generadorMontania,
        generadorAgua,
        generadorManzana,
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


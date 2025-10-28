import wollok.game.*
import juego.*
import personaje.*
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
    method generar() {
        const posicion = self.posicionAleatoria()
        const nuevoObstaculo = self.crearObstaculoAleatorio(posicion)
        nuevoObstaculo.forEach({obstaculo => obstaculosActivos.add(obstaculo)})
        return nuevoObstaculo
    }
    
    method crearObstaculoAleatorio(posicion) {
        const tipo = (1..6).anyOne()
        
        return if (tipo == 1) 
            [new Colisionable(nombre = "arbol",position = posicion)]
        else if (tipo == 2)
            [new Colisionable(nombre="piedra",position = posicion)]
        else if (tipo == 3){
            [new Colisionable(nombre = "colisionable",position = game.at(posicion.x(),posicion.y()+7)),
            new Colisionable(nombre = "montania",position = posicion)]
        }
        else if (tipo == 4){
            [new Colisionable(nombre = "agua",position = posicion)]
        }
        else if (tipo == 5){
            [new Manzana(nombre = "manzana",position = posicion)]
        }
        else {
            [new Herradura(nombre="herradura",position = posicion)]
        }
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


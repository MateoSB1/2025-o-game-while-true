import wollok.game.*
import juego.*

class Colisionable {
    var property position
    
    method nombre() = "colisionable"
    method image() = self.nombre() + ".png" 

    method avanzar(paso) {
        self.position(self.position().left(paso))
    }

    method estaFueraDePantalla() {
        return self.position().x() < -5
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
    override method nombre() = "agua"
}

class Invisible inherits Colisionable {
    
}
class Herradura inherits Colisionable{
    override method nombre() = "herradura"

    
}

class Manzana inherits Colisionable {
    override method nombre() = "manzana"

    method text(cantidadManzanas) = "10"

}

const manzanaMostrar = new Manzana(position = game.at(game.width() , alturaJuego -8))
const herraduraMostrar = new Herradura(position = game.at(game.width() +10 , alturaJuego -8))





object generadorObjetos {
    const obstaculosActivos = []
    var anchoJuego = 0
    var altoJuego = 0
    const posicionesSenderos = [5, 12, 19, 26, 33]
    method configurar(ancho, alto) {
        anchoJuego = ancho
        altoJuego = alto
    }
    
    method generar() {
        const posicion = self.posicionAleatoria()
        const nuevoObstaculo = self.crearObstaculoAleatorio(posicion)
        // if(nuevoObstaculo.className().equals(Montania)){
        //     console.println("Colisionaste con un árbol ")

        // }
        nuevoObstaculo.forEach({obstaculo => obstaculosActivos.add(obstaculo)})
        return nuevoObstaculo
    }
    
    method crearObstaculoAleatorio(posicion) {
        const tipo = (1..4).anyOne()
        
        return if (tipo == 1) 
            [new Arbol(position = posicion)]
        else if (tipo == 2)
            [new Piedra(position = posicion)]
        else if (tipo == 3){
            [new Invisible(position = game.at(posicion.x(),posicion.y()+7)),
            new Montania(position = posicion)]
        }
        else {
            [new Agua(position = posicion)]
        }
        //else [new Herradura(position=posicion)]
    }
    
    method posicionAleatoria() {
        const x = anchoJuego
        const y = posicionesSenderos.anyOne()
        return game.at(x, y)
    }
    
    method obstaculos() = obstaculosActivos

    method actualizarMovimiento(paso) {
        obstaculosActivos.forEach({ obstaculo => 
            obstaculo.avanzar(paso)
        })
        // tenemos un solo tick que lidera la batuta
        // no se si esto nos puede traer problemas
        
        self.limpiarObstaculosFuera()
    }

    method limpiarObstaculosFuera() {
        const obstaculosFuera = obstaculosActivos.filter({ obstaculo => 
            obstaculo.estaFueraDePantalla()
        })
        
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


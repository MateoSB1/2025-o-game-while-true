import wollok.game.*

class Colisionable {
    var property position
    
    method nombre() = "colisionable"
    method image() = self.nombre() + ".png" 

    method avanzar(paso) {
        self.position(self.position().left(paso))
    }

    method estaFueraDePantalla() {  // ✅ SIN parámetro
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

object generadorObjetos {
    const tiposObstaculos = [Agua, Arbol, Piedra, Montania]
    const obstaculosActivos = []
    
    var anchoJuego = 0
    var altoJuego = 0
    
    method configurar(ancho, alto) {
        anchoJuego = ancho
        altoJuego = alto
    }
    
    method anchoJuego() = anchoJuego
    method altoJuego() = altoJuego
    
    method generar() {
        const tipoAleatorio = tiposObstaculos.anyOne()
        const nuevoObstaculo = new tipoAleatorio(
            position = self.posicionAleatoria()
        )
        obstaculosActivos.add(nuevoObstaculo)
        return nuevoObstaculo
    }
    
    method posicionAleatoria() {
        const x = anchoJuego + 5
        const y = (10 .. altoJuego - 20).anyOne()
        return game.at(x, y)
    }
    
    method obstaculos() = obstaculosActivos

    method actualizarMovimiento(paso) {
        obstaculosActivos.forEach({ obstaculo => 
            obstaculo.avanzar(paso)
        })
        
        self.limpiarObstaculosFuera()
    }

    method limpiarObstaculosFuera() {
        const obstaculosFuera = obstaculosActivos.filter({ obstaculo => 
            obstaculo.estaFueraDePantalla()  // ✅ Sin parámetro
        })
        
        obstaculosFuera.forEach({ obstaculo =>
            game.removeVisual(obstaculo)
            obstaculosActivos.remove(obstaculo)
        })
    }
}
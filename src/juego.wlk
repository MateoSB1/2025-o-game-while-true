import wollok.game.*
import personaje.*
import mapa.*
import objetosAChocar.*

const anchoJuego = 163
const alturaJuego = 54

//820 ancho
//270 alto
//cellsize 5
//ancho carril 35px

object juego {
  

    method empezar() {
        controladorDesierto.inicializar(anchoJuego)

        controladorDesierto.desiertos().forEach({desierto => game.addVisual(desierto)})

        game.addVisual(pony)
        keyboard.up().onPressDo({ if(pony.position().y() < game.height()-25) pony.moverArriba() })
        keyboard.down().onPressDo({if(pony.position().y() > 10) pony.moverAbajo() })
        
    }
    
    //Por ahora para que funcione un poco, pero se va a otra logica
    // method porAhora() { 
    //     game.addVisual(piedra1)

    //     game.onTick(50, "movimiento", { 
    //                                 controladorDesierto.avanzar(1,anchoJuego) 
    //                                 piedra1.avanzar(1)}) 

    //     game.whenCollideDo(pony, {otro => game.removeTickEvent("movimiento") pony.morir() })
    // }

}

object generadorObjetos {
    const tiposObstaculos = [Agua, Arbol, Piedra, Montania]
    const obstaculosActivos = []
    
    
    // AGREGADO: Método para configurar desde el programa
    method configurar(ancho, alto) {
        anchoJuego = ancho
        altoJuego = alto
    }
    
    method generar() {
        const tipoAleatorio = tiposObstaculos.anyOne()
        const nuevoObstaculo = new tipoAleatorio(
            position = self.posicionAleatoria()
        )
        obstaculosActivos.add(nuevoObstaculo)
        return nuevoObstaculo
    }
    
    method posicionAleatoria() {  // SOLO UNO
        // Aparece en el borde derecho con altura aleatoria
        const x = anchoJuego + 5  // CORREGIDO: usa la variable
        const y = (10 .. altoJuego - 20).anyOne()  // CORREGIDO
        return game.at(x, y)
    }
    
    method obstaculos() = obstaculosActivos

    method actualizarMovimiento(paso) {  // CORREGIDO: typo
        obstaculosActivos.forEach({ obstaculo => 
            obstaculo.avanzar(paso)
        })
        
        self.limpiarObstaculosFuera()
    }

    method limpiarObstaculosFuera() {
        const obstaculosFuera = obstaculosActivos.filter({ obstaculo => 
            obstaculo.estaFueraDePantalla()  // CORREGIDO: sin parámetro
        })
        
        // NOTA: Este forEach funciona porque se ejecuta desde el onTick del programa
        obstaculosFuera.forEach({ obstaculo =>
            game.removeVisual(obstaculo)
            obstaculosActivos.remove(obstaculo)
        })
    }
}
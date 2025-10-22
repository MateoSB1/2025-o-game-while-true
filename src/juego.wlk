import wollok.game.*
import personaje.*
import mapa.*
import objetosAChocar.*

const anchoJuego = 163
const alturaJuego = 54

object juego {
    const velocidadPaso = 1
    var velocidad = velocidadPaso

    method inicializar() {
        controladorDesierto.inicializar(anchoJuego)
        controladorDesierto.desiertos().forEach({ desierto => game.addVisual(desierto) })

        generadorObjetos.configurar(anchoJuego, alturaJuego)

        game.addVisual(pony)
        keyboard.up().onPressDo({ if(pony.position().y() < game.height()-25) pony.moverArriba() })
        keyboard.down().onPressDo({ if(pony.position().y() > 10) pony.moverAbajo() })
        
    }
    method inicializarVelocidad() {
        velocidad = velocidadPaso
    }

    method Empezar(tiempoTick) {
        generadorObjetos.limpiarTodo()


        game.onTick(tiempoTick, "movimiento", { 
            controladorDesierto.avanzar(1, anchoJuego)
            generadorObjetos.actualizarMovimiento(1)
        })

        //hay que implementar que incremente la velocidad
        // game.onTick(15000, "aumentadorVelocidad",{
        //     velocidad = velocidad + 0.5
            
        // })
        
        self.generarObstaculos()
        self.chocar()
    }

    method generarObstaculos() {
            game.onTick(1800, "generar obstaculo", {
            const nuevoObstaculo = generadorObjetos.generar()
            nuevoObstaculo.forEach({obstaculo => game.addVisual(obstaculo)})
        })
    }
    method chocar() {
        game.whenCollideDo(pony, { otro => 
            self.ejecutarChocar()
        })
    }

    method ejecutarChocar() {
        game.removeTickEvent("movimiento")
        game.removeTickEvent("generar obstaculo")
        pony.morir()
    
        keyboard.space().onPressDo({pony.reposicionar() self.Empezar(30)  }) //revisar pq acelera cada vez que se toca la tecla

    }

    
}
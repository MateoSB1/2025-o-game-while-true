import wollok.game.*
import personaje.*
import mapa.*
import objetosAChocar.*

const anchoJuego = 163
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
    const tio
    
    //Por ahora para que funcione un poco, pero se va a otra logica
    method porAhora() { 
        game.addVisual(piedra1)

        game.onTick(50, "movimiento", { 
                                    controladorDesierto.avanzar(1,anchoJuego) 
                                    piedra1.avanzar(1)}) 

        game.whenCollideDo(pony, {otro => game.removeTickEvent("movimiento") pony.morir() })
    }

}
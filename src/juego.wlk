import wollok.mirror.*
import wollok.game.*
import personaje.*
import mapa.*
import objetosAChocar.*

const anchoJuego = 163
const alturaJuego = 54
const varGenerarColisionables = 30



object juego {
    const velocidadPaso = 0.7
    var velocidad = velocidadPaso
    var comenzoAAvanzar = 0 //Se usa para desactivar el espacio de comenzar a jugar

    var contadorPaso = 0
    var contadorPasoGenerador = 30

    method inicializar() {
        controladorDesierto.inicializar(anchoJuego)
        controladorDesierto.desiertos().forEach({ desierto => game.addVisual(desierto) })

        generadorObjetos.configurar(anchoJuego, alturaJuego)
        game.addVisual(pony)
        keyboard.up().onPressDo({ if(pony.position().y() < game.height()-25) pony.moverArriba() })
        keyboard.down().onPressDo({ if(pony.position().y() > 10) pony.moverAbajo() })


        keyboard.space().onPressDo({ self.comprobarEnterInicio() self.reiniciarJuego()}) 

        self.manejarObjetosColeccionables()

        game.whenCollideDo(pony, { otro => self.ejecutarChocar()})
        // Aca hay que hacer una modificacion, para poner objetos colisionables recolectables y 
        // no muera en el proceso. 
    }

    method comprobarEnterInicio() {
        if(comenzoAAvanzar == 0){
            self.Empezar(1)
        }
    }

    method inicializarVelocidad() {
        velocidad = velocidadPaso
    }

    method Empezar(tiempoTick) {
        self.inicializarVelocidad()
        comenzoAAvanzar = 1
        game.onTick(1, "movimiento", { self.avanzar()})        
    }

    method avanzar() {
        controladorDesierto.avanzar(velocidad, anchoJuego)
        generadorObjetos.actualizarMovimiento(velocidad)
          
        // Esto lo tendriamos que poner en el pony
        const posicionInstant = pony.position()
        game.removeVisual(pony)
        game.addVisual(pony)

        contadorPaso = contadorPaso + 1
        contadorPasoGenerador = contadorPasoGenerador + 1

        if(contadorPasoGenerador  >= varGenerarColisionables){
            self.generarObstaculos()
            contadorPasoGenerador = 0
        }
        if(contadorPaso >= 2000 && velocidad < 1.5){
            velocidad = velocidad + 0.1
            contadorPaso = 0
        }
    }

    method generarObstaculos() {
        const nuevoObstaculo = generadorObjetos.generar()
        nuevoObstaculo.forEach({obstaculo => game.addVisual(obstaculo)})
    }
    

    method ejecutarChocar() {
        game.removeTickEvent("movimiento")
        pony.morir()
    }   

    method reiniciarJuego() {
        if(pony.position().y() >= game.height()-10){ 
            pony.reposicionar() 
            generadorObjetos.limpiarTodo()
            game.removeTickEvent("movimiento")
            self.Empezar(1)
        }
    }
    

    method manejarObjetosColeccionables(){
        game.addVisual(manzanaMostrar)
        game.addVisual(herraduraMostrar)
    }

} 


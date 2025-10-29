import wollok.mirror.*
import wollok.game.*
import personaje.*
import mapa.*
import objetosAChocar.*
import contadores.*
import pantalla.*

const anchoJuego = 163
const alturaJuego = 54
const celda = 5
const posicionesSenderos = [5, 12, 19, 26, 33]

const varGenerarColisionables = 25


object juego {
    const velocidadPaso = 0.7

    var velocidad = velocidadPaso
    var comenzoAAvanzar = 0 
    var contadorPaso = 0
    var contadorPasoGenerador = 30

    method inicializar() {
        
        controladorMapa.inicializar(anchoJuego)
        controladorMapa.desiertos().forEach({ desierto => game.addVisual(desierto) })

        game.addVisual(pantallaInicio)
        game.addVisual(contadorManzanas)
        game.addVisual(contadorHerraduras)


        keyboard.up().onPressDo({ if(pony.position().y() < game.height()-25) pony.moverArriba() })
        keyboard.down().onPressDo({ if(pony.position().y() > 10) pony.moverAbajo() })
        keyboard.space().onPressDo({ self.comprobarEnterInicio() self.reiniciarJuego()}) 

        game.whenCollideDo(pony, { otro => self.ejecutarChocar(otro)})
    }

    method comprobarEnterInicio() {
        if(comenzoAAvanzar == 0){
            self.Empezar(1)
        }
    }

    method inicializarVelocidad() {velocidad = velocidadPaso}

    method Empezar(tiempoTick) {
        game.addVisual(pony)
        game.removeVisual(pantallaFinal)
        game.removeVisual(pantallaInicio)
        self.inicializarVelocidad()
        comenzoAAvanzar = 1
        game.onTick(1, "movimiento", { self.avanzar()})        
    }

    method avanzar() {
        controladorMapa.avanzar(velocidad, anchoJuego)
        generadorObjetos.actualizarMovimiento(velocidad)

        game.removeVisual(pony)
        game.addVisual(pony)

        game.removeVisual(contadorManzanas)
        game.addVisual(contadorManzanas)

        game.removeVisual(contadorHerraduras)
        game.addVisual(contadorHerraduras)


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
    

    method ejecutarChocar(objeto) {
        if(!objeto.coleccionable()){
            game.removeTickEvent("movimiento")
            pony.morir()
            game.addVisual(pantallaFinal)
            game.removeVisual(pony)
        }
        else{
            pony.contarColeccionable(objeto)
            game.removeVisual(objeto)
        }
    }   
    method reiniciarJuego() {
        if(pony.position().y() >= game.height()-10){ 
            pony.reiniciarManzanas()
            pony.reiniciarHerraduras()
            pony.reposicionar() 
            generadorObjetos.limpiarTodo()
            game.removeTickEvent("movimiento")
            self.Empezar(1)
        }
    }
} 

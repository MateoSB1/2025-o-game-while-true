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
    const sonidoAmbiente = game.sound("ambiente_sound.wav")
    
    var velocidad = velocidadPaso
    var comenzoAAvanzar = 0 
    var contadorPaso = 0
    var contadorPasoGenerador = 30

    method inicializar() {
        sonidoAmbiente.volume(0.2)
        controladorMapa.inicializar(anchoJuego)
        controladorMapa.desiertos().forEach({ desierto => game.addVisual(desierto) })
        self.play()
        self.loop()
        game.addVisual(pantallaInicio)
        game.addVisual(contadorManzanas)
        game.addVisual(contadorHerraduras)

        keyboard.space().onPressDo({ self.comprobarEnterInicio() self.reiniciarJuego()}) 
        keyboard.up().onPressDo({ if(pony.position().y() < game.height()-25) pony.moverArriba() })
        keyboard.down().onPressDo({ if(pony.position().y() > 10) pony.moverAbajo() })

        game.whenCollideDo(pony, { otro => self.ejecutarChocar(otro)})
    }

    method comprobarEnterInicio() {
        if(comenzoAAvanzar == 0){
            self.Empezar(1)
        }
    }

    method inicializarVelocidad() {velocidad = velocidadPaso}

    method Empezar(tiempoTick) {
        pony.play()
        pony.loop()
        pony.perdi(false)
        game.addVisual(pony)
        game.removeVisual(pantallaFinal)
        game.removeVisual(pantallaPuntuacion)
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
        if(contadorPaso >= 2000 && velocidad < 1.3){
            velocidad = velocidad + 0.1
            contadorPaso = 0
        }
    }

    method generarObstaculos() {
        const nuevoObstaculo = generadorObjetos.generar()
        nuevoObstaculo.forEach({obstaculo => game.addVisual(obstaculo)})
    }
    

    method ejecutarChocar(objeto) {
        objeto.play()
        
        if(!objeto.coleccionable()){
            pony.morir()
            pony.perdi(true) 
            game.removeTickEvent("movimiento")
            game.addVisual(pantallaFinal)
            game.addVisual(pantallaPuntuacion)
            game.removeVisual(pony)
            pony.stop()
        }
        else{
            pony.contarColeccionable(objeto)
            game.removeVisual(objeto)

        }
        game.schedule(1200, {objeto.stop()})

    }   
    method reiniciarJuego() {
        if(pony.position().y() >= game.height()-10 or pony.perdi()){ 
            pony.reiniciarItems()
            pony.reposicionar() 
            generadorObjetos.limpiarTodo()
            game.removeTickEvent("movimiento")
            self.Empezar(1)
        }
    }
    method play() { sonidoAmbiente.play() }
    method stop() { sonidoAmbiente.stop() }
    method loop() {sonidoAmbiente.shouldLoop(true)}


} 

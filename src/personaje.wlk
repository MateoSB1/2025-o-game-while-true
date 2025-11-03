import wollok.game.*
import juego.*
import objetosAChocar.*

object pony {
    const inicialPosition = game.at(game.xCenter()+50,5)

    var property position = inicialPosition
    var property cantidadManzanas = 0
    var property cantidadHerraduras = 0
    const nombreSonido = "horse_sound.mp3"

    var vivo = false
    method perdi(estado) {
        vivo = estado
    }
    method perdi() = vivo

    method nombre() = "pony"
    // method image() = self.nombre() + "1" + ".png"
    method image() = self.nombre() + "2" + ".gif"
    const sonidoCaballo = self.configurarSonido()    
    method moverArriba() {self.position(self.position().up(7))}
    method moverAbajo() {self.position(self.position().down(7))}

    method avanzar(paso) {self.position(self.position().right(paso))}
    method reposicionar() {position = inicialPosition}
    
    method morir() {
        self.position(game.at(self.position().x(),game.height()-10))
    }

    
    method sumarManzanas() {cantidadManzanas += 1}
    method sumarHerraduras() {cantidadHerraduras += 1}
    method reiniciarItems(){cantidadHerraduras = 0 cantidadManzanas = 0}

    method play() { sonidoCaballo.play() }  
    method stop() { sonidoCaballo.stop() }
    method loop() { sonidoCaballo.shouldLoop(true) }

    method volume(numero){sonidoCaballo.volume()}
    method puntuacion() = (cantidadManzanas * 2) + cantidadHerraduras
    
    method configurarSonido() {
        const audio = game.sound(nombreSonido)
        audio.volume(0.5)  
        return audio
    }
    method contarColeccionable(objeto){
        if (objeto.nombre() == "manzana") self.sumarManzanas() else self.sumarHerraduras()
    }

}


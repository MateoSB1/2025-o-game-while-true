import wollok.game.*
import juego.*
import colisionables.*
import sonido.*

object pony inherits ConSonido(nombreSonido = "horse_sound.mp3") {
    const inicialPosition = game.at(game.xCenter()+50,5)

    var property position = inicialPosition
    var property cantidadManzanas = 0
    var property cantidadHerraduras = 0
    var property muerto = false
   

    method perdi(estado) {muerto = estado}

    method nombre() = "pony"
    method image() = self.nombre() + "2" + ".gif"
    
    method moverArriba() {self.position(self.position().up(7))}
    method moverAbajo() {self.position(self.position().down(7))}
    method avanzar(paso) {self.position(self.position().right(paso))}
    method reposicionar() {position = inicialPosition}
    method morir() {self.position(game.at(self.position().x(),game.height()-10)) }

    method sumarManzanas() {cantidadManzanas += 1}
    method sumarHerraduras() {cantidadHerraduras += 1}
    method reiniciarItems(){cantidadHerraduras = 0 cantidadManzanas = 0}

    method loop() { sonido.shouldLoop(true) }

    method puntuacion() = (cantidadManzanas * 2) + cantidadHerraduras

    method contarColeccionable(objeto){
        if (objeto.nombre() == "manzana") self.sumarManzanas() else self.sumarHerraduras()
    }
}


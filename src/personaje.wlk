import wollok.game.*
import juego.*
import objetosAChocar.*

object pony {
    const inicialPosition = game.at(game.xCenter()+50,5)

    var property position = inicialPosition
    var property cantidadManzanas = 0
    var property cantidadHerraduras = 0

    method nombre() = "pony"
    method image() = self.nombre() + "1" + ".png"

    method moverArriba() {self.position(self.position().up(7))}
    method moverAbajo() {self.position(self.position().down(7))}

    method avanzar(paso) {self.position(self.position().right(paso))}
    method reposicionar() {position = inicialPosition}
    method morir() {
        self.position(game.at(self.position().x(),game.height()-10)) 
        self.text()
    }

    method text() {
        if(self.position().y() >= game.height()-10){
            return "Perdiste"
        }
        return ""
    }

    method sumarManzanas() {cantidadManzanas += 1}
    method sumarHerraduras() {cantidadHerraduras += 1}
    method reiniciarHerraduras(){cantidadHerraduras = 0 }
    method reiniciarManzanas(){cantidadManzanas = 0}
    
    method contarColeccionable(objeto){
        if (objeto.nombre() == "manzana") self.sumarManzanas() else self.sumarHerraduras()
    }

}


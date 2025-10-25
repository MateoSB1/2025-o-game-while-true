import wollok.game.*
import juego.*


object pony {
    const inicialPosition = game.at(game.xCenter()+50,5)
    var property position = inicialPosition
    method nombre() = "pony"
    method image() = self.nombre() + "1" + ".png"

    
    method moverArriba() {
        self.position(self.position().up(7))

    }
    method moverAbajo() {
        self.position(self.position().down(7))
    }

    method avanzar(paso) {
        self.position(self.position().right(paso))
      
    }

    method reposicionar() {
        position = inicialPosition
    }
    
    // method colision() { //Preguntar a Tom por responsabilidades
    //     game.whenCollideDo(self, { otro => 
    //         juego.ejecutarChocar()
    //     })
    // }

    method morir() {
        self.position(game.at(self.position().x(),game.height()-10)) //podriamos hacer que se vaya moviendo lentamente hasta llegar al cielo
        self.text()
    }

    method text() {
        if(self.position().y() >= game.height()-10){
            return "Perdiste"
        }
        return ""
    }

    method sumarObejeto(objeto) {

    }
    method restarObjeto(objeto) {

    }
   

}
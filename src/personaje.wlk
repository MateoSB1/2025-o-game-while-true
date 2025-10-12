import wollok.game.*


object pony {
    var property position = game.at(5,5)
    method nombre() = "pony"
    method image() = self.nombre() + "1" + ".png"

    
    
    method moverArriba() {
        self.position(self.position().up(13))
    }
    method moverAbajo() {
        self.position(self.position().down(13)) 
    }

    method avanzar(paso) {
        self.position(self.position().right(paso))
      
    }


}
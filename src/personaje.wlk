import wollok.game.*


object pony {
    var property position = game.at(game.xCenter()+50,5)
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

    method morir() {
        game.say(self, "Moriste")
        game.schedule(1000, { => game.removeVisual(self)})
    }


}
import wollok.game.*

class Mapa {
    var property nombre = "mapa"
    method image() = self.nombre() + ".png"
    var property position = game.at(0,0)
    
     method avanzar(paso) {
        self.position(self.position().left(paso))
      
    }

}

class Desierto inherits Mapa {
    

}

const desierto = new Desierto(nombre = "desierto")
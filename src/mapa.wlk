import wollok.game.*

class Mapa {
    var property nombre 
    var property position = game.at(0,0)
    
    method image() = self.nombre() + ".png"
    method avanzar(paso) {self.position(self.position().left(paso))}
    method estaFueraDePantalla(anchoJuego){return self.position().x() <= -anchoJuego}
    method reposicionarAlFinal(anchoJuego){self.position(game.at(anchoJuego - 1 ,0))}
}
object controladorMapa{
    const desiertos = []
    method inicializar(anchoJuego){

        const desierto1 = new Mapa(nombre = "desierto", position = game.at(0,0))
        const desierto2 = new Mapa(nombre = "desierto", position = game.at(anchoJuego,0))

        desiertos.add(desierto1)
        desiertos.add(desierto2)
    }
    method desiertos() = desiertos
    method avanzar(paso, anchoJuego){
        desiertos.forEach({desierto => desierto.avanzar(paso)
        if(desierto.estaFueraDePantalla(anchoJuego)){
            desierto.reposicionarAlFinal(anchoJuego)
        }
        })
    }
}
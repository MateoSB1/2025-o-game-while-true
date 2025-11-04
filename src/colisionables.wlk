import wollok.game.*
import juego.*
import personaje.*
import generadores.*
import sonido.*
class Colisionable inherits ConSonido{
    var property position
    var property  nombre    
    method coleccionable () = false
    method image() = self.nombre() + ".png" 
    method avanzar(paso) {self.position(self.position().left(paso))}
    method estaFueraDePantalla() {return self.position().x() < -5}
}

class Herradura inherits Colisionable{
    override  method coleccionable() = true
    method mostrar(cantidadHerraduras) = cantidadHerraduras
}

class Manzana inherits Colisionable{
    override  method coleccionable() = true
    method mostrar(cantidadManzanas) = cantidadManzanas
}

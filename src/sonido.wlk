import wollok.game.*
class ConSonido {
    const nombreSonido
    const volumenCant = 0.5
    const sonido = self.configurarSonido()
    
    method configurarSonido() {
        const audio = game.sound(nombreSonido)
        audio.volume(volumenCant)
        return audio
    }
    
    method play() { sonido.play() }
    method stop() { sonido.stop() }
    method volume(numero) { sonido.volume(numero) }
}
import wollok.game.*
import enemigos.*
import nivel.*

object personaje{
    var position = game.center()
    const image = "personaje.png"
    var property vidas = 3
    var property armaPrincipal = pistola
    var property armaUtilizada =  pistola
    var property armaSecundaria = pistola
    const juego = reyDeLaPradera

    method text() {
		return armaUtilizada.toString()
	}
	method textColor() {
		return "FF0000FF"
	}
	
    method ganarVida(){
        if (vidas < 3){
            vidas += 1
        }
    }

    // Se podria validar si tiene arma secundaria
    // El arma principal al ser una sola podria trabajarse directamente sin ser variable.
    method cambiarArma(){ 
       armaUtilizada = armaSecundaria
       game.schedule(10000, {armaUtilizada = armaPrincipal})
       armaSecundaria = null //Asertar tambien o dejarla en pistola
    }

    method recolectarArma(arma){
        armaSecundaria = arma
    }

    method image(){
        return image
    }

    method position(){
        return position
    }

    method mover(direccion){
        position = direccion.siguiente(position)
    }

    method disparar(direccion){
        armaUtilizada.disparar(direccion)
    }

    method colisionarCon(enemigo){
        vidas -= 1
        if (vidas == 0){
            juego.perderJuego()
        } else {
            juego.reiniciarNivel()
            position = game.center()
        }
    }
}

object pistola{
    var position = game.at(7,7)
    const image = "bala.png"
    const poseedor = personaje 
    const daño = 10

    method image(){
        return image
    }

    method position(){
        return position
    }

    method disparar(direccion){
        game.removeTickEvent("Arma dispara")
        game.removeVisual(self)
        position = poseedor.position()
        game.addVisual(self)
        game.onTick (100, "Arma dispara", {self.balaViajando(direccion)})
    }

    method balaViajando(direccion){
        if (position.x().between(1,game.height()-1) and position.y().between(1,game.width()-1)){
            position = direccion.siguiente(position)
        } else {
            game.removeTickEvent("Arma dispara")
            game.removeVisual(self)
            position = poseedor.position()
        }
    }

    method colisionarCon(enemigo){
        enemigo.aplicarDaño(daño)
        game.removeTickEvent("Arma dispara")
        game.removeVisual(self)
        position = poseedor.position()
    }
}
import wollok.game.*
import personaje.*
import randomizer.*
import enemigos.*

class Botiquin {
    var property position = game.at(7,5)
    var property curacionQueAporta = 20 // La idea es que tenga 2 o 3 valores randoms ej:
                                        // (20,50,80 dependiendo del daño de enemigos)

    method image(){
        return "botiquin1.png"
    }

    method colisionarConPersonaje(){
        personaje.curarCon(self)
        game.removeVisual(self)
    }
}

class Escopeta {

    var property position = game.at(9,7)

    method image(){
        return "escopeta.png"
    }

    method colisionarConPersonaje(){
        personaje.cambiarArma(self)
        game.removeVisual(self)
    }
}

class Metralleta {
    var property position = game.at(2,7)

    method image(){
        return "uzi.png"
    }

     method colisionarConPersonaje(){
        personaje.cambiarArma(self)
        game.removeVisual(self)
     }
}

class Lanzacohetes {
    var property position = game.at(10,10)
    
    method image(){
        return "lanzacohetes.png"
    }
}


object botiquinFactory {
	
    method crearEnPosicion(enemigo) {
		return new Botiquin(position = enemigo.position())
	}
}
object escopetaFactory {
	
    method crearEnPosicion(enemigo) {
		return new Escopeta(position = enemigo.position())
	}
}

object metralletaFactory {
    method crearEnPosicion(enemigo) {
		return new Metralleta(position = enemigo.position())
	}
}

object drop {
	const factories = [escopetaFactory,botiquinFactory,metralletaFactory]
	const enElTablero = #{}



	method comenzar() {
		self.nuevoDrop()
	}

	method maximo() {
		return 3
	}

	method nuevoDrop() {
		if (enElTablero.size() < self.maximo()) {
			const drop = self.crearDrop()
			game.addVisual(drop)
			enElTablero.add(drop)
		}
	}

    method crearDrop() {
		return self.elegirFactory().crear()
	}

    method elegirFactory() {
        // Para probabilidades raras
	     const probabilidad =  0.randomUpTo(1) 
		 if (probabilidad.between(0, 0.15)) {
		 	return botiquinFactory
		 }
		 else if (probabilidad.between(0.15,0.65)) {
		 	return escopetaFactory
		 }
		 else {
		 	return metralletaFactory
		 }

    }
}
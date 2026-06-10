class Criatura {
    // Comentarios sobre la correccion del profe:
    var property poderMagico // No hace flata que sea property

    const astucia // Está bien que sea atributo

    var rol

    method poderOfensivo() {
        return (poderMagico * 10) +  rol.extraRol()
    }

    method esFormidable() {
        return self.esAstuta() || self.esExtraordinaria()
    }

    method esAstuta()

    method esExtraordinaria() {
        return rol.esCriaturaExtraordinaria(self)
    }

    method cambiarRol() {
        //if (rol.condicionDeRol(nuevoRol)) {
        //    rol = nuevoRol
        //} // Horrible! Programacion a la defensiva
        rol = rol.ritualCambioRol()
        // Muchísimo mejor
    }
}

class Hada inherits Criatura {

    var kilometrosQuePuedeVolar = 2

    method aumentarKm() {
        kilometrosQuePuedeVolar = (kilometrosQuePuedeVolar + 1).min(25)
    }

    override method esAstuta() {
        return astucia > 50
    }

    override method esExtraordinaria() {
        return super() and  kilometrosQuePuedeVolar > 10
    }
}

class Duende inherits Criatura {

    override method poderOfensivo() {
        return super() * 1.1
    }

    override method esAstuta() = false
}



object guardian {

    method extraRol() {
        return 100
    }

    method esCriaturaExtraordinaria(unaCriatura) {
        return unaCriatura.poderMagico() > 50
    }

    method ritualCambioRol() {
        return new Domador(mascotas=[new Mascota(edad = 1, cuernos = false)]) // Me falta implementar la clase mascota...
    }
}

object hechicero {
    
    method estraRol() {
        return 0
    }

    method esCriaturaExtraordinaria(unaCriatura) {
        return true
    }
    
    method ritualCambioRol() {
        return guardian
    }
}

class Domador {
    
    const mascotas = []

    method estraRol() {
        return 150 * mascotas.filter({m => m.tieneCuernos()}).size()
            // Mejor alternativa: usar count en lugar de filter y luego size
    }

    method esCriaturaExtraordinaria(unaCriatura) {
        return unaCriatura.poderMagico() >= 15 and
        self.sonVeteranas()
    }

    method sonVeteranas() {
        return mascotas.all({m => m.esVeterana()})
    }

    method ritualCambioRol() {
        if(mascotas.any({m => m.tieneCuernos()})) self.error("No puede cambiar a hechicero.") // En métodos que necesiten validar, la excepcion va al inicio preferentemente
        return hechicero
    }
}





class Colonia {

    const criaturas = []

    method poderOfensivo() = criaturas.sum({c => c.poderOfensivo()})

    method cantidadCriaturasFormidables() {
            return criaturas.count({c => c.esFormidable()})
    }

    method atacarArea(unArea) {
        if(self.poderOfensivo() > unArea.poderDefensivo()) {
            unArea.esUsurpada(self)
        }
        else {
            criaturas.forEach({c => c.poderMagico() * 0.85}) // No sé si esto funciona. Debería...
        }
    }
}

class Area {

    var colonia = new Colonia(criaturas=[])

    method poderDefensivo()

    method esUsurpada(unaColonia) {
        colonia = unaColonia
    }
}

class Castillo inherits Area {

    override method poderDefensivo() {
        return 200 * colonia.cantidadCriaturasFormidables()
    }
}

class Claro inherits Area {

    override method poderDefensivo() {
        return 100 + colonia.poderOfensivo()
    }
}

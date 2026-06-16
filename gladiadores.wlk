import armas.*
import armaduras.*
class Gladiador{
    var vida=100
    
    method destreza()
    method fuerza()
    method recibirDaño(daño){
        vida-=daño
    }

    method poderDeAtaque()
    method defensa()
    method atacar(unGladiador){
        unGladiador.recibirDaño(0.max(self.poderDeAtaque()-unGladiador.defensa()))
        unGladiador.contratacar(self)
    }


    method contratacar(unGladiador){
        unGladiador.recibirDaño(0.max(self.poderDeAtaque()-unGladiador.defensa()))
    }

    method curarse(){
        vida=100
    }
}


class Mirmillones inherits Gladiador{
    const fuerza
    var armadura
    var arma

    method cambiarArma(unArma){
        arma=unArma
    }
    method cambiarArmadura(unaArmadura){
        armadura=unaArmadura
    }

    override method poderDeAtaque(){
        return arma.dañoDeAtaque()+self.fuerza() 
    }

    override method destreza()=15
    override method fuerza()=fuerza
    override method defensa()=armadura.defensaQueOtorga(self)

    method formarGrupoCon(unGladiador){
        const mirmillolanda= new Grupo(nombre="mirmillolandia")
    }


}

class Dimachaerus inherits Gladiador{
    var destreza
    const armamento=[]

    method agregarArma(unArma){
        armamento.add(unArma)
    }
    override method fuerza()=10
    override method destreza()=destreza
    override method defensa()=destreza/2
    
    override method poderDeAtaque(){
        return self.fuerza() + armamento.sum({a=>a.dañoDeAtaque()})
    }

    override method atacar(unGladiador){
        super(unGladiador)
        destreza+=1
    }
}

class Grupo{
    const nombre
    const integrantes=[]
    var cantidadDeCombates=0

    method combatir(){
        cantidadDeCombates+=1
    }

    method elegirCampeon(){
        return integrantes.max({i=> i.fuerza()})
    }

    method agregarGladiador(unGladiador){
        integrantes.add(unGladiador)
    }

    method removerIntegrante(unGladiador){
        integrantes.remove(unGladiador)
    }
}
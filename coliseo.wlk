import gladiadores.*
import armaduras.*
import armas.*

object coliseo{


    method curarGrupo(grupo){
        grupo.forEach({g=> self.curarA(g)})
    }

    method curarA(unGladiador){
        unGladiador.curarse()
    }
}
class ArmaDeFilo{
    const filo
    const longitud

    method dañoDeAtaque()=filo*longitud

}

class ArmaContundente{
    const peso
    method dañoDeAtaque()=peso
}

class Espada inherits ArmaDeFilo{

}

class Daga inherits ArmaDeFilo{

}

class Hacha inherits ArmaDeFilo{

}

class Maza inherits ArmaContundente{

}

class Martillo inherits ArmaContundente{

}
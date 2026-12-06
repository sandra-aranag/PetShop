//Genérica

class Caja <T>{
  T contenido;
  Caja(this.contenido);
}

var caja1 = Caja<int>(1);
var caja2 = Caja<String>("Hola");
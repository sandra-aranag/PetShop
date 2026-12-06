

import 'package:petshop/database/supabase_client.dart';
import 'package:petshop/models/cliente.dart';
import 'package:petshop/models/mascota.dart';
import 'package:petshop/models/pedido.dart';
import 'package:petshop/models/perro.dart';
import 'package:petshop/models/gato.dart';
import 'package:petshop/models/pez.dart';
import 'package:petshop/models/ave.dart';
import 'package:petshop/services/venta_service.dart';
import 'package:petshop/extensions/precio_extension.dart';


void main() async {
  final mascota1 = Mascota(4, 'Tod', 'zorro', 1, 1000.0, true);
  mascota1.mostrarInformacion();
  print(mascota1);

  final mascota2 = Mascota(5, 'John', 'perro', 9, 10000, true);
  mascota1.mostrarInformacion();
  print(mascota2);

  final cliente1 = Cliente(1, 'Monica E.', 'monica@email.com');
  final pedido1 = Pedido(1, cliente1, mascota1, DateTime.now());
  print(pedido1.toString());

  pedido1.mostrarResumen();

  final kurtis = Perro( 'Kurtis', 2);
  kurtis.mostrarFicha();
  kurtis.emitirSonido();

  List<Animal> animales = [
    Perro('Rex', 3),
    Gato('Mittens', 2),
    Pez('Nemo', 1),
    Ave('Tweety', 4),
  ];

  List<Mascota> catalogo =  [
    Mascota(1, 'Rex', 'perro', 3, 500.0, true),
    Mascota(2, 'Mittens', 'gato', 2, 300.0, true),
    Mascota(3, 'Nemo', 'pez', 1, 100.0, true),
    Mascota(4, 'Tweety', 'ave', 4, 200.0, true),
  ];

  
  //Comprobación funcionamiento BBDD
  var supabase = DatabaseConfig.client;
  final mascotas = await supabase.from('mascotas').select();
  print(mascotas);

  Map<String, int> stock = {
    'Pienso': 50,
    'Juguete para Gato': 30,
    'Acuario': 10,
  };

print(stock.toString());
print(stock.keys.toString());
print(stock.values.toString());

stock['Pienso'] = 45; // Actualizar el stock de Pienso
stock.containsKey('Juguete para Gato'); // Verificar si existe la clave

catalogo.any((m)=>m.especie == "perro");
catalogo.every((m)=>m.precio > 200);

var total = catalogo.fold<double>(0, (acum, mascota) => acum + mascota.precio);

print(total);

print(mascota1.precio.toEuro());

print("olga".capitalizar());

}
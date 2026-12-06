import 'package:petshop/models/cliente.dart';

void main () {

  String? nombre = "Rafa";
  nombre = "Monica";
  nombre = null;

var cliente1 = Cliente(1, "Fermin", "fermin@gmail.com", "+347888878", null);
print(cliente1.direccion?.length);

List<String>? vacunas;
print(vacunas?.length);


}
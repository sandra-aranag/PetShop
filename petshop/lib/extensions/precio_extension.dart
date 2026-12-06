extension PrecioExtension on double {
  String toEuro(){
    return "${toStringAsFixed(2)} €";
  }
}

extension NombreExtension on String {
  String capitalizar(){
    return isEmpty ? this : this[0].toUpperCase() + substring(1);
  }
}
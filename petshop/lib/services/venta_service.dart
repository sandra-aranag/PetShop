class VentaService{

double calcularPrecioConIVA(double precio){
  const iva = 0.21;
  return precio * (1 + iva);
}


double calcularDescuento (double precio, {double porcentaje = 0}){
  return precio - (precio*porcentaje);
}


}



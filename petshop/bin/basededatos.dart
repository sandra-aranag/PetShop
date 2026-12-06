import 'package:petshop/database/supabase_client.dart';

void main() async{

  //comprobación funcionamiento BBDD
  var supabase = DatabaseConfig.client;
  final mascotas = await supabase.from('mascotas').select();
  print(mascotas);
}
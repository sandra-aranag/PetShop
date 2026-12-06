import 'package:petshop/models/entidad.dart';
import 'package:petshop/models/mascota.dart';

class Repository<T extends Entidad>{
  final List<T> _items = [];

  void add(T item){
    _items.add(item);
  }

  List<T> getAll() {
    return _items;
  }

}

final mascotaRepository = Repository<Mascota>();


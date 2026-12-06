Future<String> holaMundo() async {
  return 'Hola mundo';
}




void main() async {
 print(await holaMundo());
}
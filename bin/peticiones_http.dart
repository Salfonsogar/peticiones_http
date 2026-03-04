import 'package:peticiones_http/models/user.dart';
import 'package:peticiones_http/services/user.dart';
import 'dart:io';

Future<void> main() async {
  String? opcion = '';

  do {
    print('¿Qué deseas hacer?');
    print('1) Obtener todos los usuarios');
    print('2) Obtener un usuario por ID');
    print('3) Salir');

    opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '1':
        print("Entró en 1");
        await listarUsuarios();
        break;
      case '2':
        print("Entró en 2");
        await listarUsuarioPorId();
        break;
      case '3':
        print("Saliendo...");
        break;
      default:
        print('Opción no válida');
    }
  } while (opcion != '3');
}

Future<void> listarUsuarios() async {
  var usuarios = await UserService().getUsers();
  for (var usuario in usuarios) {
    mostrarUsuario(usuario);
  }
  print("digite enter para volver al menu");
  stdin.readLineSync();
}

Future<void> listarUsuarioPorId() async {
  print('Ingresa el ID:');
  int? id = int.tryParse(stdin.readLineSync() ?? "");
  if (id != null) {
    var usuario = await UserService().getUserById(id);
    mostrarUsuario(usuario);
  } else {
    print('ID inválido');
  }
  print("Presiona ENTER para volver al menú...");
  stdin.readLineSync();
}

void mostrarUsuario(User usuario) {
  const int width = 40;
  print("");
  print("╔${"═" * width}╗");
  print("║${"USUARIO".padRight(width)}║");
  print("╠${"═" * width}╣");
  print("║${" Nombre   : ${usuario.name}".padRight(width)}║");
  print("║${" Email    : ${usuario.email}".padRight(width)}║");
  print("║${" Teléfono : ${usuario.phone}".padRight(width)}║");
  print("║${" Website  : ${usuario.website}".padRight(width)}║");
  print("╚${"═" * width}╝");
}

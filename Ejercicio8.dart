// Validación de un Usuario: comparacion de string(Login)

import 'dart:io';

class Usuario {
  final String nombreUsuario;
  final String contrasena;

  Usuario(this.nombreUsuario, this.contrasena);

  bool validarLogin(String inputUsuario, String inputContrasena) {
    return inputUsuario == nombreUsuario && inputContrasena == contrasena;
  }
}

void main() {
  Usuario usuario = Usuario('admin', '1234');
  print('Ingrese su nombre de usuario:');
  String? inputUsuario = stdin.readLineSync();
  print('Ingrese su contraseña:');
  String? inputContrasena = stdin.readLineSync();

  if (inputUsuario != null && inputContrasena != null) {
    if (usuario.validarLogin(inputUsuario, inputContrasena)) {
      print('¡Login exitoso! Bienvenido, $inputUsuario.');
    } else {
      print('Error: Nombre de usuario o contraseña incorrectos.');
    }
  }
}

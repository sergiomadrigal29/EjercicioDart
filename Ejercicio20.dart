// 20.Validación de Contraseña: Verificar longitud mínima.

import 'dart:io';

class ValidacionContrasena {
  bool validarContrasena(String contrasena) {
    return contrasena.length >= 8;
  }
}

void main() {
  ValidacionContrasena validacion = ValidacionContrasena();
  print('Ingrese una contraseña para validar (mínimo 8 caracteres):');
  String? inputContrasena = stdin.readLineSync();

  if (inputContrasena != null) {
    if (validacion.validarContrasena(inputContrasena)) {
      print('Contraseña válida.');
    } else {
      print('Contraseña inválida. Debe tener al menos 8 caracteres.');
    }
  }
}

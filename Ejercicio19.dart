// Generador de Email: Concatenación de nombre y dominio.

import 'dart:io';

class GeneradorEmail {
  void generarEmail(String nombre, String dominio) {
    String email = '$nombre@$dominio';
    print('El email generado es: $email');
  }
}

void main() {
  GeneradorEmail generadorEmail = GeneradorEmail();
  print('Ingrese el nombre para el email:');
  String? nombre = stdin.readLineSync();
  print('Ingrese el dominio para el email (ejemplo: gmail.com):');
  String? dominio = stdin.readLineSync();
  if (nombre != null && dominio != null) {
    generadorEmail.generarEmail(nombre, dominio);
  }
}

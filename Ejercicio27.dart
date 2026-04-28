// 27.Analizador de Texto: Contar palabras en una frase.

import 'dart:io';

class AnalizadorTexto {
  int contarPalabras(String frase) {
    List<String> palabras = frase.split(' ');
    return palabras.length;
  }
}

void main() {
  AnalizadorTexto analizador = AnalizadorTexto();
  print('Ingrese una frase para analizar:');
  String? inputFrase = stdin.readLineSync();

  if (inputFrase != null) {
    int cantidadPalabras = analizador.contarPalabras(inputFrase);
    print('La cantidad de palabras en la frase es: $cantidadPalabras');
  }
}

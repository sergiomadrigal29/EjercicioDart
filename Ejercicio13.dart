// Inversión de Cadena: Manipulación de strings.
import 'dart:io';

class InversionCadena {
  void invertirCadena(String cadena) {
    String cadenaInvertida = cadena.split('').reversed.join('');
    print('Cadena original: $cadena');
    print('Cadena invertida: $cadenaInvertida');
  }
}

void main() {
  InversionCadena inversionCadena = InversionCadena();
  print('Ingrese una cadena para invertirla:');
  String? input = stdin.readLineSync();
  if (input != null) {
    inversionCadena.invertirCadena(input);
  }
}

// 29.Verificador de ano Bisiesto: Lógica condicional compleja.

import 'dart:io';

class VerificadoranoBisiesto {
  bool esBisiesto(int ano) {
    if ((ano % 4 == 0 && ano % 100 != 0) || (ano % 400 == 0)) {
      return true;
    }
    return false;
  }
}

void main() {
  VerificadoranoBisiesto verificador = VerificadoranoBisiesto();
  print('Ingrese un ano para verificar si es bisiesto:');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? ano = int.tryParse(input);
    if (ano != null) {
      if (verificador.esBisiesto(ano)) {
        print('El ano $ano es bisiesto.');
      } else {
        print('El ano $ano no es bisiesto.');
      }
    }
  }
}

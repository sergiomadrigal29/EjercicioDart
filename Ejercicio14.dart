// Contador de Vocales: Uso de expresiones regulares o bucles.
import 'dart:io';

class ContadorVocales {
  void contarVocales(String texto) {
    int contador = 0;
    for (int i = 0; i < texto.length; i++) {
      if ('aeiouAEIOU'.contains(texto[i])) {
        contador++;
      }
    }
    print('El número de vocales en el texto es: $contador');
  }
}

void main() {
  ContadorVocales contadorVocales = ContadorVocales();
  print('Ingrese un texto para contar las vocales:');
  String? input = stdin.readLineSync();
  if (input != null) {
    contadorVocales.contarVocales(input);
  }
}

// Calculadora de Hipotenusa: Teorema de Pitágoras.

import 'dart:io';
import 'dart:math';

class Hipotenusa {
  void calcularHipotenusa(double cateto1, double cateto2) {
    double hipotenusa = sqrt(pow(cateto1, 2) + pow(cateto2, 2));
    print(
      'La hipotenusa de un triángulo con catetos $cateto1 y $cateto2 es: ${hipotenusa.toStringAsFixed(2)}',
    );
  }
}

void main() {
  Hipotenusa hipotenusa = Hipotenusa();
  print('Ingrese el primer cateto:');
  String? cateto1Input = stdin.readLineSync();
  print('Ingrese el segundo cateto:');
  String? cateto2Input = stdin.readLineSync();
  if (cateto1Input != null && cateto2Input != null) {
    double? cateto1 = double.tryParse(cateto1Input);
    double? cateto2 = double.tryParse(cateto2Input);
    if (cateto1 != null && cateto2 != null) {
      hipotenusa.calcularHipotenusa(cateto1, cateto2);
    }
  }
}

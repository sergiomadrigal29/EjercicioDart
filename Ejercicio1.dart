// Área de un Círculo: Uso de la constante PI.
import 'dart:math';
import 'dart:io';

class Circulo {
  void calcularArea() {
    print('Ingrese la area del círculo:');
    double? area = double.tryParse(stdin.readLineSync()!);
    if (area != null) {
      area = pi * pow(area, 2);
      print('El área del círculo es: ${area.toStringAsFixed(2)}');
    }
  }
}

void main() => Circulo().calcularArea();

// Cálculo de Interés Simple: Fórmula I = P * R * T.

import 'dart:io';

class InteresSimple {
  void calcularInteresSimple(double principal, double tasa, double tiempo) {
    double interes = principal * (tasa / 100) * tiempo;
    print(
      'Principal: \$${principal.toStringAsFixed(2)}\nTasa: ${tasa.toStringAsFixed(2)}%\nTiempo: ${tiempo.toStringAsFixed(2)} años\nInterés Simple: \$${interes.toStringAsFixed(2)}',
    );
  }
}

void main() {
  InteresSimple interesSimple = InteresSimple();
  print('Ingrese el monto principal:');
  String? principalInput = stdin.readLineSync();
  print('Ingrese la tasa de interés anual (en %):');
  String? tasaInput = stdin.readLineSync();
  print('Ingrese el tiempo en años:');
  String? tiempoInput = stdin.readLineSync();

  if (principalInput != null && tasaInput != null && tiempoInput != null) {
    double? principal = double.tryParse(principalInput);
    double? tasa = double.tryParse(tasaInput);
    double? tiempo = double.tryParse(tiempoInput);

    if (principal != null && tasa != null && tiempo != null) {
      interesSimple.calcularInteresSimple(principal, tasa, tiempo);
    }
  }
}

// Clasificación de IMC: Índice de Masa Corporal.
import 'dart:io';

class ClasificacionIMC {
  void calcularIMC(double peso, double altura) {
    double imc = peso / (altura * altura);
    print('Tu IMC es: ${imc.toStringAsFixed(2)}');
    if (imc < 18.5) {
      print('Clasificación: Bajo peso');
    } else if (imc >= 18.5 && imc < 25) {
      print('Clasificación: Peso normal');
    } else if (imc >= 25 && imc < 30) {
      print('Clasificación: Sobrepeso');
    } else {
      print('Clasificación: Obesidad');
    }
  }
}

void main() {
  ClasificacionIMC imc = ClasificacionIMC();
  print('Ingrese su peso en kg:');
  String? pesoInput = stdin.readLineSync();
  print('Ingrese su altura en metros:');
  String? alturaInput = stdin.readLineSync();
  if (pesoInput != null && alturaInput != null) {
    double? peso = double.tryParse(pesoInput);
    double? altura = double.tryParse(alturaInput);
    if (peso != null && altura != null) {
      imc.calcularIMC(peso, altura);
    }
  }
}

// Calculadora Básica: Estructura switch para operaciones.
import 'dart:io';

class Calculadora {
  void calcular(double num1, double num2, String operacion) {
    double resultado;
    switch (operacion) {
      case '+':
        resultado = num1 + num2;
        print('El resultado de $num1 + $num2 es: $resultado');
        break;
      case '-':
        resultado = num1 - num2;
        print('El resultado de $num1 - $num2 es: $resultado');
        break;
      case '*':
        resultado = num1 * num2;
        print('El resultado de $num1 * $num2 es: $resultado');
        break;
      case '/':
        if (num2 != 0) {
          resultado = num1 / num2;
          print('El resultado de $num1 / $num2 es: $resultado');
        } else {
          print('Error: No se puede dividir por cero.');
        }
        break;
      default:
        print('Operación no válida. Use +, -, *, o /.');
    }
  }
}

void main() {
  Calculadora calculadora = Calculadora();
  print('Ingrese el primer número:');
  String? input1 = stdin.readLineSync();
  print('Ingrese el segundo número:');
  String? input2 = stdin.readLineSync();
  print('Ingrese la operación (+, -, *, /):');
  String? operacion = stdin.readLineSync();

  if (input1 != null && input2 != null && operacion != null) {
    double? num1 = double.tryParse(input1);
    double? num2 = double.tryParse(input2);
    if (num1 != null && num2 != null) {
      calculadora.calcular(num1, num2, operacion);
    }
  }
}

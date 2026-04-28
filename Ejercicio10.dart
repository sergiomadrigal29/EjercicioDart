// Factorial de un Número: Uso de ciclos for.
import 'dart:io';

class Factorial {
  void calcularFactorial(int numero) {
    int resultado = 1;
    for (int i = 1; i <= numero; i++) {
      resultado *= i;
    }
    print('El factorial de $numero es: $resultado');
  }
}

void main() {
  Factorial factorial = Factorial();
  print('Ingrese un número para calcular su factorial:');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? numero = int.tryParse(input);
    if (numero != null) {
      factorial.calcularFactorial(numero);
    }
  }
}

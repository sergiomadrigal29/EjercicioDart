// Suma de Números Naturales: Acumuladores.
import 'dart:io';

class SumaNumerosNaturales {
  void calcularSuma(int n) {
    int suma = 0;
    for (int i = 1; i <= n; i++) {
      suma += i;
    }
    print('La suma de los primeros $n números naturales es: $suma');
  }
}

void main() {
  SumaNumerosNaturales sumaNumerosNaturales = SumaNumerosNaturales();
  print(
    'Ingrese un número para calcular la suma de los primeros N números naturales:',
  );
  String? input = stdin.readLineSync();
  if (input != null) {
    int? n = int.tryParse(input);
    if (n != null) {
      sumaNumerosNaturales.calcularSuma(n);
    }
  }
}

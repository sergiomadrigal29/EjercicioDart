// Promedio de 3 Notas: Uso de listas y sumatorias.
import 'dart:io';

class Promedio {
  void calcularPromedio(List<double> notas) {
    double suma = notas.reduce((a, b) => a + b);
    double promedio = suma / notas.length;
    print('El promedio de las notas es: ${promedio.toStringAsFixed(2)}');
  }
}

void main() {
  Promedio promedio = Promedio();
  List<double> notas = [];
  print('Ingrese las 3 notas:');
  for (int i = 0; i < 3; i++) {
    String? input = stdin.readLineSync();
    if (input != null) {
      double? nota = double.tryParse(input);
      if (nota != null) {
        notas.add(nota);
      }
    }
  }
  promedio.calcularPromedio(notas);
}

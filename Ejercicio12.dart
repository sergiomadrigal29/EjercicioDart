// Tabla de Multiplicar: Ciclos anidados o simples.
import 'dart:io';

class TablaMultiplicar {
  void mostrarTabla(int numero) {
    print('Tabla de multiplicar del $numero:');
    for (int i = 1; i <= 10; i++) {
      print('$numero x $i = ${numero * i}');
    }
  }
}

void main() {
  TablaMultiplicar tablaMultiplicar = TablaMultiplicar();
  print('Ingrese un número para mostrar su tabla de multiplicar:');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? numero = int.tryParse(input);
    if (numero != null) {
      tablaMultiplicar.mostrarTabla(numero);
    }
  }
}

// Número Mayor: Comparar tres números ingresados.
import 'dart:io';

class NumeroMayor {
  void encontrarMayor(int num1, int num2, int num3) {
    int mayor = num1;
    if (num2 > mayor) {
      mayor = num2;
    }
    if (num3 > mayor) {
      mayor = num3;
    }
    print('El número mayor es: $mayor');
  }
}

void main() {
  NumeroMayor numeroMayor = NumeroMayor();
  print('Ingrese el primer número:');
  String? input1 = stdin.readLineSync();
  print('Ingrese el segundo número:');
  String? input2 = stdin.readLineSync();
  print('Ingrese el tercer número:');
  String? input3 = stdin.readLineSync();

  if (input1 != null && input2 != null && input3 != null) {
    int? num1 = int.tryParse(input1);
    int? num2 = int.tryParse(input2);
    int? num3 = int.tryParse(input3);
    if (num1 != null && num2 != null && num3 != null) {
      numeroMayor.encontrarMayor(num1, num2, num3);
    }
  }
}

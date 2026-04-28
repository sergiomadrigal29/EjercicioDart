// Simulador de Cajero: Retiros con validación de saldo.

import 'dart:io';

class Cajero {
  double saldo;

  Cajero(this.saldo);

  void retirar(double monto) {
    if (monto <= saldo) {
      saldo -= monto;
      print('Retiro exitoso. Saldo restante: \$${saldo.toStringAsFixed(2)}');
    } else {
      print(
        'Error: Fondos insuficientes. Saldo actual: \$${saldo.toStringAsFixed(2)}',
      );
    }
  }
}

void main() {
  Cajero cajero = Cajero(1000.00); // Saldo inicial
  print('Bienvenido al cajero automático.');
  print('Ingrese el monto a retirar:');
  String? input = stdin.readLineSync();
  if (input != null) {
    double? monto = double.tryParse(input);
    if (monto != null) {
      cajero.retirar(monto);
    }
  }
}

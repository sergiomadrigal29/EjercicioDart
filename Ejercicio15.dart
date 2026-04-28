// 15. Conversor de Moneda: Tasas de cambio (Dólar a Córdoba).

import 'dart:io';

class ConversorMoneda {
  void convertirDolarANicordoba(double dolares) {
    const double tasaCambio = 36.5; // Ejemplo de tasa de cambio
    double cordobas = dolares * tasaCambio;
    print(
      '\$$dolares dólares equivalen a ${cordobas.toStringAsFixed(2)} córdobas',
    );
  }
}

void main() {
  ConversorMoneda conversor = ConversorMoneda();
  print('Ingrese la cantidad en dólares:');
  String? input = stdin.readLineSync();
  if (input != null) {
    double? dolares = double.tryParse(input);
    if (dolares != null) {
      conversor.convertirDolarANicordoba(dolares);
    }
  }
}

// Conversión Celsius a Fahrenheit: Fórmulas matemáticas simples.

import 'dart:io';

class TemperatureConverter {
  // Método para convertir Celsius a Fahrenheit
  double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }
}

void main() {
  TemperatureConverter converter = TemperatureConverter();

  print('Ingrese la temperatura en grados Celsius:');
  double? celsius = double.tryParse(stdin.readLineSync()!);
  if (celsius != null) {
    double fahrenheit = converter.celsiusToFahrenheit(celsius);
    print('$celsius °C es igual a $fahrenheit °F');
  }
}

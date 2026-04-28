// 25. Conversor de Minutos a Horas: División entera y residuo.

import 'dart:io';

class ConversorMinutos {
  void convertirMinutos(int minutos) {
    int horas = minutos ~/ 60; // División entera para obtener horas
    int minutosRestantes =
        minutos % 60; // Residuo para obtener minutos restantes
    print(
      '$minutos minutos son equivalentes a $horas horas y $minutosRestantes minutos.',
    );
  }
}

void main() {
  ConversorMinutos conversorMinutos = ConversorMinutos();
  print('Ingrese el número de minutos para convertir a horas:');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? minutos = int.tryParse(input);
    if (minutos != null) {
      conversorMinutos.convertirMinutos(minutos);
    }
  }
}

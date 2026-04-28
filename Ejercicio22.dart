// Días transcurridos en el año: Uso de Duration.

import 'dart:io';

class DiasTranscurridos {
  void calcularDiasTranscurridos(int dia, int mes) {
    DateTime fechaInicio = DateTime(DateTime.now().year, 1, 1);
    DateTime fechaActual = DateTime(DateTime.now().year, mes, dia);
    Duration diferencia = fechaActual.difference(fechaInicio);
    print('Días transcurridos en el año: ${diferencia.inDays}');
  }
}

void main() {
  DiasTranscurridos diasTranscurridos = DiasTranscurridos();
  print('Ingrese el día (1-31):');
  String? diaInput = stdin.readLineSync();
  print('Ingrese el mes (1-12):');
  String? mesInput = stdin.readLineSync();

  if (diaInput != null && mesInput != null) {
    int? dia = int.tryParse(diaInput);
    int? mes = int.tryParse(mesInput);
    if (dia != null && mes != null) {
      diasTranscurridos.calcularDiasTranscurridos(dia, mes);
    }
  }
}

// Formateador de Fechas: Cambiar YYYY-MM-DD a formato largo.

import 'dart:io';

class FormateadorFechas {
  void formatearFecha(String fecha) {
    try {
      DateTime date = DateTime.parse(fecha);
      String fechaFormateada =
          '${_obtenerNombreMes(date.month)} ${date.day}, ${date.year}';
      print('Fecha formateada: $fechaFormateada');
    } catch (e) {
      print('Formato de fecha inválido. Por favor, use YYYY-MM-DD.');
    }
  }

  String _obtenerNombreMes(int mes) {
    const meses = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre',
    ];
    return meses[mes - 1];
  }
}

void main() {
  FormateadorFechas formateadorFechas = FormateadorFechas();
  print('Ingrese una fecha en formato YYYY-MM-DD:');
  String? input = stdin.readLineSync();
  if (input != null) {
    formateadorFechas.formatearFecha(input);
  }
}

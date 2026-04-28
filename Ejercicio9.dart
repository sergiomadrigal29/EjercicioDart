// Día de la Semana: Determinar nombre del día según número (1-7).
import 'dart:io';

class DiaSemana {
  void determinarDia(int numero) {
    String dia;
    switch (numero) {
      case 1:
        dia = 'Lunes';
        break;
      case 2:
        dia = 'Martes';
        break;
      case 3:
        dia = 'Miércoles';
        break;
      case 4:
        dia = 'Jueves';
        break;
      case 5:
        dia = 'Viernes';
        break;
      case 6:
        dia = 'Sábado';
        break;
      case 7:
        dia = 'Domingo';
        break;
      default:
        print('Número inválido. Ingrese un número entre 1 y 7.');
        return;
    }
    print('El día de la semana es: $dia');
  }
}

void main() {
  DiaSemana diaSemana = DiaSemana();
  print('Ingrese un número del 1 al 7 para determinar el día de la semana:');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? numero = int.tryParse(input);
    if (numero != null) {
      diaSemana.determinarDia(numero);
    }
  }
}

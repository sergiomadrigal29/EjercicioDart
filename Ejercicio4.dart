// Cálculo de Edad: Uso de DateTime.
import 'dart:io';

class AgeCalculator {
  int calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
}

void main() {
  AgeCalculator ageCalculator = AgeCalculator();

  print('Ingrese su fecha de nacimiento (YYYY-MM-DD):');
  String? input = stdin.readLineSync();
  if (input != null) {
    try {
      DateTime birthDate = DateTime.parse(input);
      int age = ageCalculator.calculateAge(birthDate);
      print('Su edad es: $age años');
    } catch (e) {
      print('Formato de fecha inválido. Por favor, use YYYY-MM-DD.');
    }
  }
}

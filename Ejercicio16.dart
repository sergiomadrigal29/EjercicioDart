// Cálculo de Salario Neto: Deducciones de ley (INSS/IR).

import 'dart:io';

class SalarioNeto {
  void calcularSalarioNeto(double salarioBruto) {
    const double inss = 0.07; // Deducción del INSS
    const double ir = 0.10; // Deducción del IR

    double deducciones = salarioBruto * (inss + ir);
    double salarioNeto = salarioBruto - deducciones;

    print(
      'Salario Bruto: \$${salarioBruto.toStringAsFixed(2)}\nDeducciones: \$${deducciones.toStringAsFixed(2)}\nSalario Neto: \$${salarioNeto.toStringAsFixed(2)}',
    );
  }
}

void main() {
  SalarioNeto salarioNeto = SalarioNeto();
  print('Ingrese el salario bruto:');
  String? input = stdin.readLineSync();
  if (input != null) {
    double? salarioBruto = double.tryParse(input);
    if (salarioBruto != null) {
      salarioNeto.calcularSalarioNeto(salarioBruto);
    }
  }
}

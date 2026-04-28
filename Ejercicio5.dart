// 5. Descuento del 15%: Operaciones de porcentaje.
import 'dart:io';

class Descuento {
  void calcularDescuento(double precio) {
    double descuento = precio * 0.15;
    double precioFinal = precio - descuento;
    print('El precio original es: \$${precio.toStringAsFixed(2)}');
    print('El descuento del 15% es: \$${descuento.toStringAsFixed(2)}');
    print(
      'El precio final después del descuento es: \$${precioFinal.toStringAsFixed(2)}',
    );
  }
}

void main() {
  Descuento descuento = Descuento();
  print('Ingrese el precio del producto:');
  String? input = stdin.readLineSync();
  if (input != null) {
    double? precio = double.tryParse(input);
    if (precio != null) {
      descuento.calcularDescuento(precio);
    }
  }
}

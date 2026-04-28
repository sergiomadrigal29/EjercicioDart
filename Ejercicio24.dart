// 24.Buscador de Elementos: Verificar si un item existe en una lista.

import 'dart:io';

class BuscadorElementos {
  bool buscarElemento(List<String> lista, String elemento) {
    return lista.contains(elemento);
  }
}

void main() {
  BuscadorElementos buscador = BuscadorElementos();
  List<String> lista = ['Telefono', 'Laptop', 'Cama', 'Silla', 'Mesa'];

  print('Ingrese un elemento para buscar en la lista:');
  String? inputElemento = stdin.readLineSync();

  if (inputElemento != null) {
    if (buscador.buscarElemento(lista, inputElemento)) {
      print('El elemento "$inputElemento" existe en la lista.');
    } else {
      print('El elemento "$inputElemento" no se encuentra en la lista.');
    }
  }
}

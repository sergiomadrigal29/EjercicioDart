//Lista de Tareas (To-Do): Uso de List<String>.

import 'dart:io';

class ListaTareas {
  List<String> tareas = [];

  void agregarTarea(String tarea) {
    tareas.add(tarea);
    print('Tarea agregada: $tarea');
  }

  void mostrarTareas() {
    print('Lista de Tareas:');
    for (int i = 0; i < tareas.length; i++) {
      print('${i + 1}. ${tareas[i]}');
    }
  }
}

void main() {
  ListaTareas listaTareas = ListaTareas();
  print('Ingrese una tarea para agregar a la lista (o "salir" para terminar):');
  while (true) {
    String? input = stdin.readLineSync();
    if (input != null && input.toLowerCase() == 'salir') {
      break;
    } else if (input != null) {
      listaTareas.agregarTarea(input);
    }
  }
  listaTareas.mostrarTareas();
}

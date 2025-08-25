// Ejercicio 10: Sistema de Valoraciones y Reseñas
import 'dart:io';

/// Clase que representa una reseña
class Resena {
  String usuario;
  int calificacion; // 1-5
  String comentario;
  DateTime fecha;
  int utilidad; // cantidad de veces que la reseña fue marcada como útil

  Resena({
    required this.usuario,
    required this.calificacion,
    required this.comentario,
    required this.fecha,
    this.utilidad = 0,
  });

  /// Marcar reseña como útil
  void marcarComoUtil() {
    utilidad++;
  }

  @override
  String toString() {
    return "$usuario | Calificación: $calificacion | ${fecha.toLocal()} \nComentario: $comentario \nÚtil: $utilidad";
  }
}

/// Sistema de gestión de reseñas
class SistemaResenas {
  List<Resena> resenas = [];

  /// Agregar reseña
  void agregarResena(Resena resena) {
    resenas.add(resena);
    print("Reseña agregada correctamente.");
  }

  /// Calcular promedio de calificaciones
  double promedioCalificaciones() {
    if (resenas.isEmpty) return 0.0;
    int suma = resenas.fold(0, (prev, r) => prev + r.calificacion);
    return suma / resenas.length;
  }

  /// Filtrar reseñas por estrellas
  List<Resena> filtrarPorEstrellas(int estrellas) {
    return resenas.where((r) => r.calificacion == estrellas).toList();
  }

  /// Mostrar las reseñas más útiles
  List<Resena> masUtiles({int top = 3}) {
    List<Resena> copia = List.from(resenas);
    copia.sort((a, b) => b.utilidad.compareTo(a.utilidad));
    return copia.take(top).toList();
  }

  /// Mostrar estadísticas básicas
  void mostrarEstadisticas() {
    print("\n=== ESTADÍSTICAS DE RESEÑAS ===");
    print("Total de reseñas: ${resenas.length}");
    print("Promedio de calificaciones: ${promedioCalificaciones().toStringAsFixed(2)}");
    for (int i = 5; i >= 1; i--) {
      print("Reseñas con $i estrellas: ${filtrarPorEstrellas(i).length}");
    }
  }

  /// Listar todas las reseñas
  void mostrarTodas() {
    if (resenas.isEmpty) {
      print("No hay reseñas registradas.");
      return;
    }
    print("\n=== LISTA DE RESEÑAS ===");
    for (var r in resenas) {
      print(r);
      print("---------------------------");
    }
  }

  /// Marcar una reseña como útil por índice
  void marcarResenaComoUtil(int index) {
    if (index < 0 || index >= resenas.length) {
      print("Índice inválido.");
      return;
    }
    resenas[index].marcarComoUtil();
    print("Reseña marcada como útil.");
  }
}

/// Función principal con menú interactivo
void main() {
  SistemaResenas sistema = SistemaResenas();
  int opcion;

  do {
    print("\n=== SISTEMA DE RESEÑAS ===");
    print("1. Agregar reseña");
    print("2. Listar todas las reseñas");
    print("3. Filtrar reseñas por estrellas");
    print("4. Mostrar promedio de calificaciones");
    print("5. Mostrar reseñas más útiles");
    print("6. Marcar reseña como útil");
    print("0. Salir");
    stdout.write("Opción: ");
    opcion = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

    switch (opcion) {
      case 1:
        stdout.write("Usuario: ");
        String usuario = stdin.readLineSync() ?? "";
        stdout.write("Calificación (1-5): ");
        int? calificacion = int.tryParse(stdin.readLineSync() ?? "");
        if (calificacion == null || calificacion < 1 || calificacion > 5) {
          print("Calificación inválida.");
          break;
        }
        stdout.write("Comentario: ");
        String comentario = stdin.readLineSync() ?? "";
        sistema.agregarResena(Resena(
          usuario: usuario,
          calificacion: calificacion,
          comentario: comentario,
          fecha: DateTime.now(),
        ));
        break;

      case 2:
        sistema.mostrarTodas();
        break;

      case 3:
        stdout.write("Ingrese la cantidad de estrellas (1-5): ");
        int? estrellas = int.tryParse(stdin.readLineSync() ?? "");
        if (estrellas == null || estrellas < 1 || estrellas > 5) {
          print("Número de estrellas inválido.");
          break;
        }
        List<Resena> filtradas = sistema.filtrarPorEstrellas(estrellas);
        if (filtradas.isEmpty) {
          print("No hay reseñas con $estrellas estrellas.");
        } else {
          print("\n=== RESEÑAS CON $estrellas ESTRELLAS ===");
          for (var r in filtradas) {
            print(r);
            print("---------------------------");
          }
        }
        break;

      case 4:
        print("Promedio de calificaciones: ${sistema.promedioCalificaciones().toStringAsFixed(2)}");
        break;

      case 5:
        print("\n=== RESEÑAS MÁS ÚTILES ===");
        for (var r in sistema.masUtiles()) {
          print(r);
          print("---------------------------");
        }
        break;

      case 6:
        sistema.mostrarTodas();
        stdout.write("Ingrese el índice de la reseña a marcar como útil (0 es la primera): ");
        int? index = int.tryParse(stdin.readLineSync() ?? "");
        if (index == null) {
          print("Índice inválido.");
          break;
        }
        sistema.marcarResenaComoUtil(index);
        break;

      case 0:
        print("Saliendo del sistema de reseñas...");
        break;

      default:
        print("Opción inválida, intente nuevamente.");
    }
  } while (opcion != 0);
}

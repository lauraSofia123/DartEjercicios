// Ejercicio 9: Gestor de Archivos Móvil Mejorado
import 'dart:io';

/// Clase que representa un archivo
class Archivo {
  String nombre;
  int tamano; // en KB
  String tipo; // ej: txt, jpg, mp3
  DateTime fechaCreacion;
  String ruta; // Carpeta donde se encuentra el archivo

  Archivo(this.nombre, this.tamano, this.tipo, this.ruta)
      : fechaCreacion = DateTime.now();

  @override
  String toString() {
    return "$nombre.$tipo | ${tamano}KB | Creado: ${fechaCreacion.toLocal()} | Carpeta: $ruta";
  }
}

/// Clase que representa el gestor de archivos
class GestorArchivos {
  List<Archivo> archivos = [];

  /// Agrega un archivo
  void agregarArchivo(Archivo archivo) {
    archivos.add(archivo);
    print("Archivo '${archivo.nombre}.${archivo.tipo}' agregado en la carpeta '${archivo.ruta}'.");
  }

  /// Lista todos los archivos o los de una carpeta específica
  void listarArchivos({String? carpeta}) {
    List<Archivo> lista = carpeta == null
        ? archivos
        : archivos.where((a) => a.ruta == carpeta).toList();

    if (lista.isEmpty) {
      print("No hay archivos${carpeta != null ? " en '$carpeta'" : ""}.");
      return;
    }

    print("\n=== LISTA DE ARCHIVOS${carpeta != null ? " en $carpeta" : ""} ===");
    for (var a in lista) {
      print(a);
    }
  }

  /// Busca archivos por nombre
  void buscarPorNombre(String nombre) {
    var encontrados = archivos
        .where((a) => a.nombre.toLowerCase().contains(nombre.toLowerCase()))
        .toList();
    if (encontrados.isEmpty) {
      print("No se encontraron archivos con '$nombre'.");
      return;
    }
    print("\n=== Resultados de búsqueda por nombre '$nombre' ===");
    for (var a in encontrados) {
      print(a);
    }
  }

  /// Busca archivos por tipo
  void buscarPorTipo(String tipo) {
    var encontrados =
        archivos.where((a) => a.tipo.toLowerCase() == tipo.toLowerCase()).toList();
    if (encontrados.isEmpty) {
      print("No se encontraron archivos de tipo '$tipo'.");
      return;
    }
    print("\n=== Archivos tipo '$tipo' ===");
    for (var a in encontrados) {
      print(a);
    }
  }

  /// Calcula espacio usado total o de una carpeta
  void calcularEspacioUsado({String? carpeta}) {
    int total = (carpeta == null
        ? archivos
        : archivos.where((a) => a.ruta == carpeta))
        .fold(0, (suma, a) => suma + a.tamano);
    print("Espacio usado${carpeta != null ? " en '$carpeta'" : ""}: ${total}KB (${(total / 1024).toStringAsFixed(2)} MB)");
  }

  /// Organiza archivos por fecha
  void organizarPorFecha({String? carpeta}) {
    List<Archivo> lista = carpeta == null
        ? archivos
        : archivos.where((a) => a.ruta == carpeta).toList();
    lista.sort((a, b) => a.fechaCreacion.compareTo(b.fechaCreacion));
    print("Archivos organizados por fecha${carpeta != null ? " en '$carpeta'" : ""} (más antiguos primero).");
    for (var a in lista) print(a);
  }

  /// Organiza archivos por tamaño
  void organizarPorTamano({String? carpeta}) {
    List<Archivo> lista = carpeta == null
        ? archivos
        : archivos.where((a) => a.ruta == carpeta).toList();
    lista.sort((a, b) => a.tamano.compareTo(b.tamano));
    print("Archivos organizados por tamaño${carpeta != null ? " en '$carpeta'" : ""} (de menor a mayor).");
    for (var a in lista) print(a);
  }

  /// Transfiere un archivo a otra carpeta
  void transferirArchivo(String nombre, String nuevaRuta) {
    try {
      Archivo archivo = archivos.firstWhere(
        (a) => a.nombre.toLowerCase() == nombre.toLowerCase(),
      );
      String carpetaAnterior = archivo.ruta;
      archivo.ruta = nuevaRuta;
      print("Archivo '${archivo.nombre}.${archivo.tipo}' transferido de '$carpetaAnterior' a '$nuevaRuta'.");
    } catch (e) {
      print("No se encontró el archivo '$nombre'.");
    }
  }
}

void main() {
  GestorArchivos gestor = GestorArchivos();
  int opcion;

  do {
    print("\n=== GESTOR DE ARCHIVOS MÓVIL ===");
    print("1. Agregar archivo");
    print("2. Listar archivos");
    print("3. Buscar por nombre");
    print("4. Buscar por tipo");
    print("5. Calcular espacio usado");
    print("6. Organizar por fecha");
    print("7. Organizar por tamaño");
    print("8. Transferir archivo entre carpetas");
    print("0. Salir");
    stdout.write("Opción: ");
    opcion = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

    switch (opcion) {
      case 1:
        stdout.write("Nombre del archivo (sin extensión): ");
        String nombre = stdin.readLineSync() ?? "";
        stdout.write("Tamaño en KB: ");
        int? tamano = int.tryParse(stdin.readLineSync() ?? "");
        stdout.write("Tipo (ej: txt, jpg, mp3): ");
        String tipo = stdin.readLineSync() ?? "";
        stdout.write("Ruta (ej: /Documentos): ");
        String ruta = stdin.readLineSync() ?? "";

        if (tamano == null) {
          print("Tamaño inválido.");
          break;
        }

        gestor.agregarArchivo(Archivo(nombre, tamano, tipo, ruta));
        break;

      case 2:
        stdout.write("¿Desea listar archivos de una carpeta específica? (si/no): ");
        String respuesta = stdin.readLineSync()?.toLowerCase() ?? "no";
        if (respuesta == "si") {
          stdout.write("Ingrese la carpeta: ");
          String carpeta = stdin.readLineSync() ?? "";
          gestor.listarArchivos(carpeta: carpeta);
        } else {
          gestor.listarArchivos();
        }
        break;

      case 3:
        stdout.write("Ingrese el nombre a buscar: ");
        String nombre = stdin.readLineSync() ?? "";
        gestor.buscarPorNombre(nombre);
        break;

      case 4:
        stdout.write("Ingrese el tipo a buscar: ");
        String tipo = stdin.readLineSync() ?? "";
        gestor.buscarPorTipo(tipo);
        break;

      case 5:
        stdout.write("¿Desea calcular espacio de una carpeta específica? (si/no): ");
        String respEspacio = stdin.readLineSync()?.toLowerCase() ?? "no";
        if (respEspacio == "si") {
          stdout.write("Ingrese la carpeta: ");
          String carpeta = stdin.readLineSync() ?? "";
          gestor.calcularEspacioUsado(carpeta: carpeta);
        } else {
          gestor.calcularEspacioUsado();
        }
        break;

      case 6:
        stdout.write("¿Desea organizar archivos de una carpeta específica? (si/no): ");
        String respFecha = stdin.readLineSync()?.toLowerCase() ?? "no";
        if (respFecha == "si") {
          stdout.write("Ingrese la carpeta: ");
          String carpeta = stdin.readLineSync() ?? "";
          gestor.organizarPorFecha(carpeta: carpeta);
        } else {
          gestor.organizarPorFecha();
        }
        break;

      case 7:
        stdout.write("¿Desea organizar archivos de una carpeta específica? (si/no): ");
        String respTamano = stdin.readLineSync()?.toLowerCase() ?? "no";
        if (respTamano == "si") {
          stdout.write("Ingrese la carpeta: ");
          String carpeta = stdin.readLineSync() ?? "";
          gestor.organizarPorTamano(carpeta: carpeta);
        } else {
          gestor.organizarPorTamano();
        }
        break;

      case 8:
        stdout.write("Ingrese el nombre del archivo a transferir: ");
        String nombre = stdin.readLineSync() ?? "";
        stdout.write("Ingrese la nueva carpeta: ");
        String nuevaRuta = stdin.readLineSync() ?? "";
        gestor.transferirArchivo(nombre, nuevaRuta);
        break;

      case 0:
        print("Cerrando gestor de archivos...");
        break;

      default:
        print("Opción inválida.");
    }
  } while (opcion != 0);
}

class Usuario {
  String nombre;
  List<Libro> librosDisponibles;
  List<Intercambio> intercambios;

  Usuario(this.nombre)
      : librosDisponibles = [],
        intercambios = [];

  void agregarLibro(Libro libro) {
    librosDisponibles.add(libro);
  }
}

class Libro {
  String titulo;
  String autor;

  Libro(this.titulo, this.autor);

  @override
  String toString() => "$titulo de $autor";
}

class Intercambio {
  Usuario solicitante;
  Usuario duenio;   // 
  Libro libro;
  String estado;

  Intercambio(this.solicitante, this.duenio, this.libro)
      : estado = "Pendiente";

  void aceptar() => estado = "Aceptado";
  void rechazar() => estado = "Rechazado";

  @override
  String toString() =>
      "Libro: $libro | Solicitante: ${solicitante.nombre} | Dueño: ${duenio.nombre} | Estado: $estado";
}

void main() {
  Usuario usuario1 = Usuario("Mauro");
  Usuario usuario2 = Usuario("Ana");

  Libro libro1 = Libro("El Alquimista", "Paulo Coelho");
  usuario2.agregarLibro(libro1);

  Intercambio intercambio = Intercambio(usuario1, usuario2, libro1);
  usuario1.intercambios.add(intercambio);
  usuario2.intercambios.add(intercambio);

  // Cambiar estado
  intercambio.aceptar();

  print("Intercambio estado: ${intercambio.estado}");
  print(intercambio); // 
}
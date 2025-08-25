import 'dart:io';

void main() {
  print("=== Calculadora de Tiempo de Viaje Urbano ===");

  // Entrada
  stdout.write("Distancia (km): ");
  double distancia = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Medio de transporte (1-Bicicleta, 2-Carro, 3-Transporte Público): ");
  int transporte = int.tryParse(stdin.readLineSync() ?? "") ?? 1;

  stdout.write("Hora del día (1-Pico, 2-No pico): ");
  int hora = int.tryParse(stdin.readLineSync() ?? "") ?? 2;

  // Velocidades según transporte y hora
  double velocidad;
  switch (transporte) {
    case 1:
      velocidad = 15; // bicicleta
      break;
    case 2:
      velocidad = (hora == 1) ? 20 : 40; // carro
      break;
    case 3:
      velocidad = (hora == 1) ? 15 : 25; // transporte público
      break;
    default:
      velocidad = 10; // caso inválido
  }

  // Cálculo en minutos
  double tiempo = distancia / velocidad * 60;

  // Convertir a horas y minutos
  int horas = (tiempo ~/ 60);
  int minutos = (tiempo % 60).round();

  // Salida
  print("\n--- Resultado ---");
  print("Distancia: $distancia km");
  print("Velocidad promedio: $velocidad km/h");
  print("Tiempo estimado: $horas horas y $minutos minutos");
}

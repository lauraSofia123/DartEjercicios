// Ejercicio 1: Calculadora de Propinas para Delivery
// Autor: [Laura Sofia]
// Descripción: Este programa calcula la propina y el total a pagar
// según el valor del pedido y la calidad del servicio recibido.

import 'dart:io';

void main() {
  // 1. ENTRADA: Pedir al usuario el valor del pedido
  stdout.write("Ingrese el valor del pedido: ");
  double valorPedido = double.parse(stdin.readLineSync()!);

  // 2. ENTRADA: Preguntar por el tipo de servicio
  stdout.write("Ingrese el tipo de servicio (comida/farmacia/supermercado): ");
  String tipoServicio = stdin.readLineSync()!.toLowerCase();

  // 3. ENTRADA: Preguntar por la calidad del servicio
  stdout.write("Ingrese la calidad del servicio (excelente/bueno/regular): ");
  String calidad = stdin.readLineSync()!.toLowerCase();

  // 4. PROCESO: Definir el porcentaje de propina según la calidad
  double porcentajePropina;
  switch (calidad) {
    case "excelente":
      porcentajePropina = 0.20; // 20% de propina
      break;
    case "bueno":
      porcentajePropina = 0.15; // 15% de propina
      break;
    case "regular":
      porcentajePropina = 0.10; // 10% de propina
      break;
    default:
      print("⚠️ Calidad no válida, se asumirá 'regular'.");
      porcentajePropina = 0.10;
  }

  // 5. PROCESO: Calcular la propina y el total a pagar
  double propina = valorPedido * porcentajePropina;
  double totalPagar = valorPedido + propina;

  // 6. PROCESO: Crear un mensaje personalizado según la calidad
  String mensaje;
  if (calidad == "excelente") {
    mensaje = "¡Gracias por su confianza! El repartidor hizo un trabajo sobresaliente.";
  } else if (calidad == "bueno") {
    mensaje = "El servicio fue bueno, gracias por apoyar al repartidor.";
  } else {
    mensaje = "El servicio fue aceptable, siempre se aprecia la propina.";
  }

  // 7. SALIDA: Mostrar el resumen del pedido al usuario
  print("\n--- Resumen del pedido ---");
  print("Tipo de servicio: $tipoServicio");
  print("Valor del pedido: \$${valorPedido.toStringAsFixed(2)}");
  print("Propina sugerida: \$${propina.toStringAsFixed(2)}");
  print("Total a pagar: \$${totalPagar.toStringAsFixed(2)}");
  print("Mensaje: $mensaje");
}

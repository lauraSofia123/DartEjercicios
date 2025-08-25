// Archivo: ejercicio5_descuentos.dart
// Programa que calcula descuentos escalonados en compras online
// Autor: [Laura Sofia]
// Curso: ADSO - Ejercicio 5
//
// Reglas de descuento:
//  - $0 – $50     -> 0%
//  - $51 – $100   -> 5%
//  - $101 – $200  -> 10%
//  - Más de $200  -> 15%
//
// El programa debe mostrar: descuento aplicado, ahorro, subtotal sin IVA,
// valor del IVA (19%) y total final con IVA.

import 'dart:io';

void main() {
  print("=== Calculadora de Descuentos por Volumen ===");

  // Solicitar el monto de la compra
  stdout.write("Ingrese el monto de la compra: ");
  String? entrada = stdin.readLineSync();

  // Convertir entrada a número, si es inválida se toma 0
  double monto = double.tryParse(entrada ?? "0") ?? 0;

  // Validación: no se permiten valores negativos
  if (monto < 0) {
    print("Error: El monto no puede ser negativo.");
    return; // salir del programa
  }

  // Determinar el porcentaje de descuento según el rango
  double descuento;
  if (monto <= 50) {
    descuento = 0.0;
  } else if (monto <= 100) {
    descuento = 0.05;
  } else if (monto <= 200) {
    descuento = 0.10;
  } else {
    descuento = 0.15;
  }

  // Cálculos
  double ahorro = monto * descuento;          // valor descontado
  double subtotal = monto - ahorro;           // monto con descuento, sin IVA
  double iva = subtotal * 0.19;               // IVA del 19%
  double total = subtotal + iva;              // total a pagar

  // Mostrar resultados
  print("\n--- Resultados de la compra ---");
  print("Monto inicial:        \$${monto.toStringAsFixed(2)}");
  print("Descuento aplicado:   ${(descuento * 100).toStringAsFixed(0)}%");
  print("Ahorro:               \$${ahorro.toStringAsFixed(2)}");
  print("Subtotal (sin IVA):   \$${subtotal.toStringAsFixed(2)}");
  print("IVA (19%):            \$${iva.toStringAsFixed(2)}");
  print("TOTAL a pagar:        \$${total.toStringAsFixed(2)}");
}

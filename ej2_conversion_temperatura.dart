// Ejercicio 2: Verificador de Contraseñas Seguras
// Este programa evalúa la seguridad de una contraseña ingresada por el usuario
// considerando longitud, uso de mayúsculas, minúsculas, números y caracteres especiales.

import 'dart:io';

void main() {
  print("=== Verificador de Contraseñas Seguras ===");

  // Entrada: contraseña ingresada por el usuario
  stdout.write("Ingrese una contraseña: ");
  String password = stdin.readLineSync()!;

  // Inicializamos el puntaje
  int score = 0;

  // Validación de criterios de seguridad
  if (password.length >= 8) score++; // Longitud mínima de 8 caracteres
  if (RegExp(r'[A-Z]').hasMatch(password)) score++; // Contiene mayúsculas
  if (RegExp(r'[a-z]').hasMatch(password)) score++; // Contiene minúsculas
  if (RegExp(r'[0-9]').hasMatch(password)) score++; // Contiene números
  if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) score++; // Contiene símbolos

  // Determinar nivel de seguridad en función del puntaje
  String nivel;
  if (score <= 2) {
    nivel = "Débil";
  } else if (score == 3) {
    nivel = "Media";
  } else if (score == 4) {
    nivel = "Fuerte";
  } else {
    nivel = "Muy Fuerte";
  }

  // Salida: mostrar nivel de seguridad
  print("\n--- Resultado ---");
  print("Nivel de seguridad: $nivel");

  // Recomendación en caso de no ser "Muy Fuerte"
  if (nivel != "Muy Fuerte") {
    print("Sugerencia: Usa mayúsculas, minúsculas, números y símbolos.");
  }
}

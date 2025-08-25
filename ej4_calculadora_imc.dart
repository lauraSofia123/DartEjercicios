import 'dart:io';

void main() {
  print("===== Generador de QR para WiFi =====");

  // Pedir nombre de la red (SSID)
  stdout.write("Ingrese el nombre de la red (SSID): ");
  String? ssid = stdin.readLineSync();

  // Validar que el SSID no esté vacío
  if (ssid == null || ssid.isEmpty) {
    print("El nombre de la red no puede estar vacío.");
    return;
  }

  // Pedir contraseña
  stdout.write("Ingrese la contraseña de la red: ");
  String? password = stdin.readLineSync();

  // Si el usuario no pone nada, se considera sin clave
  if (password == null) password = "";

  // Pedir tipo de seguridad
  stdout.write("Tipo de seguridad (WPA / WEP / nada): ");
  String? seguridad = stdin.readLineSync();

  // Normalizar la entrada
  seguridad = seguridad?.toUpperCase();

  if (seguridad != "WPA" && seguridad != "WEP" && seguridad != "NADA") {
    print("Tipo de seguridad no válido. Se usará WPA por defecto.");
    seguridad = "WPA";
  }

  // Construcción de la cadena en formato estándar para QR WiFi
  String qrData = (seguridad == "NADA")
      ? "WIFI:T:nopass;S:$ssid;;"
      : "WIFI:T:$seguridad;S:$ssid;P:$password;;";

  // Salida final
  print("\n===== Resultado =====");
  print("Nombre de red (SSID): $ssid");
  print("Contraseña: ${password.isEmpty ? 'Sin contraseña' : password}");
  print("Seguridad: $seguridad");
  print("\nCadena para generar QR:");
  print(qrData);
  print("\nCopie esta cadena en un generador de QR online para conectarse al WiFi automáticamente.");
}

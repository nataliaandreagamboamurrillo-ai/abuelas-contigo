import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/clima.dart';

/// Consulta el clima actual en la API pública Open-Meteo (no necesita clave).
class ClimaService {
  // Ciudad -> [latitud, longitud]
  static const Map<String, List<double>> ciudades = {
    'Bogotá': [4.71, -74.07],
    'Medellín': [6.25, -75.56],
    'Cali': [3.45, -76.53],
    'Barranquilla': [10.96, -74.80],
  };

  Future<Clima> obtener(String ciudad) async {
    final c = ciudades[ciudad]!;
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=${c[0]}&longitude=${c[1]}'
        '&current=temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code');
    // Tiempo de espera de 8 segundos.
    final respuesta = await http.get(url).timeout(const Duration(seconds: 8));
    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor: ${respuesta.statusCode}');
    }
    return Clima.fromJson(jsonDecode(respuesta.body) as Map<String, dynamic>);
  }
}

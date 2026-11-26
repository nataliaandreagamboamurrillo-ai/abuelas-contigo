/// Respuesta de Open-Meteo convertida a un modelo de Dart.
class Clima {
  final double temperatura;
  final int humedad;
  final double viento;
  final int codigo; // weather_code de Open-Meteo

  Clima(
      {required this.temperatura,
      required this.humedad,
      required this.viento,
      required this.codigo});

  factory Clima.fromJson(Map<String, dynamic> json) {
    final c = json['current'] as Map<String, dynamic>;
    return Clima(
      temperatura: (c['temperature_2m'] as num).toDouble(),
      humedad: (c['relative_humidity_2m'] as num).toInt(),
      viento: (c['wind_speed_10m'] as num).toDouble(),
      codigo: (c['weather_code'] as num).toInt(),
    );
  }

  String get descripcion {
    if (codigo == 0) return 'Despejado';
    if (codigo <= 3) return 'Parcialmente nublado';
    if (codigo == 45 || codigo == 48) return 'Neblina';
    if (codigo >= 51 && codigo <= 67) return 'Lluvia';
    if (codigo >= 71 && codigo <= 77) return 'Nieve';
    if (codigo >= 80 && codigo <= 82) return 'Aguaceros';
    if (codigo >= 95) return 'Tormenta';
    return 'Nublado';
  }

  String get emoji {
    if (codigo == 0) return '☀️';
    if (codigo <= 3) return '⛅';
    if (codigo == 45 || codigo == 48) return '🌫️';
    if (codigo >= 51 && codigo <= 82) return '🌧️';
    if (codigo >= 95) return '⛈️';
    return '☁️';
  }

  /// Consejo sencillo según el clima y la temperatura.
  String get consejo {
    if (codigo >= 51) {
      return 'Está lloviendo: mejor quédate en casa o lleva paraguas.';
    }
    if (temperatura < 15) return 'Hace frío: lleva un abrigo si sales.';
    if (temperatura > 28) return 'Hace calor: toma agua y evita el sol fuerte.';
    return 'Clima agradable para una caminata corta.';
  }
}

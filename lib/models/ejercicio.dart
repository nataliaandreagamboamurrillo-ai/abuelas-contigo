class Ejercicio {
  final int id;
  final String nombre;
  final String emoji;
  final int minutos;
  final List<String> pasos;

  const Ejercicio(this.id, this.nombre, this.emoji, this.minutos, this.pasos);

  /// Lista fija de ejercicios suaves.
  static const List<Ejercicio> todos = [
    Ejercicio(0, 'Giro de hombros', '🙆‍♀️', 3, [
      'Siéntate con la espalda recta.',
      'Sube los hombros hacia las orejas.',
      'Gíralos hacia atrás 10 veces, despacio.',
      'Respira profundo al terminar.',
    ]),
    Ejercicio(1, 'Caminata suave', '🚶‍♀️', 10, [
      'Usa zapatos cómodos.',
      'Camina a paso tranquilo.',
      'Mantén la cabeza arriba y respira por la nariz.',
      'Detente si te sientes cansada.',
    ]),
    Ejercicio(2, 'Estiramiento de brazos', '🤸‍♀️', 5, [
      'Estira un brazo al frente.',
      'Con la otra mano llévalo suave hacia el pecho.',
      'Sostén 15 segundos y cambia de brazo.',
    ]),
    Ejercicio(3, 'Levantar talones', '🦶', 4, [
      'Apóyate en el respaldo de una silla.',
      'Sube sobre las puntas de los pies.',
      'Baja despacio. Repite 10 veces.',
    ]),
  ];
}

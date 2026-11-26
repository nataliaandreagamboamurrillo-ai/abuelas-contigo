class Medicamento {
  final int? id;
  final String nombre;
  final String dosis;
  final String hora; // formato HH:mm

  Medicamento(
      {this.id, required this.nombre, required this.dosis, required this.hora});

  Map<String, dynamic> toMap() =>
      {'nombre': nombre, 'dosis': dosis, 'hora': hora};

  factory Medicamento.fromMap(Map<String, dynamic> m) => Medicamento(
        id: m['id'] as int,
        nombre: m['nombre'] as String,
        dosis: m['dosis'] as String,
        hora: m['hora'] as String,
      );
}

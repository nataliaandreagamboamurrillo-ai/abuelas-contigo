class Contacto {
  final int? id;
  final String nombre;
  final String telefono;
  final String parentesco;

  Contacto(
      {this.id,
      required this.nombre,
      required this.telefono,
      required this.parentesco});

  Map<String, dynamic> toMap() =>
      {'nombre': nombre, 'telefono': telefono, 'parentesco': parentesco};

  factory Contacto.fromMap(Map<String, dynamic> m) => Contacto(
        id: m['id'] as int,
        nombre: m['nombre'] as String,
        telefono: m['telefono'] as String,
        parentesco: m['parentesco'] as String,
      );
}

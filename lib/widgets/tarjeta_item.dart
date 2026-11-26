import 'package:flutter/material.dart';
import '../theme.dart';

/// Tarjeta rosada reutilizable para listas (medicinas, contactos, ejercicios).
class TarjetaItem extends StatelessWidget {
  final String emoji;
  final String titulo;
  final String subtitulo;
  final Widget? accion;
  final VoidCallback? onTap;

  const TarjetaItem({
    super.key,
    required this.emoji,
    required this.titulo,
    required this.subtitulo,
    this.accion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colores.suave, width: 2),
          ),
          child: Row(children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colores.suave, borderRadius: BorderRadius.circular(16)),
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titulo,
                      style: const TextStyle(
                          fontSize: 19, fontWeight: FontWeight.w800)),
                  Text(subtitulo,
                      style: const TextStyle(fontSize: 15, color: Colores.gris)),
                ],
              ),
            ),
            if (accion != null) accion!,
          ]),
        ),
      ),
    );
  }
}

/// Mensaje que se muestra cuando una lista está vacía.
class EstadoVacio extends StatelessWidget {
  final String mensaje;
  const EstadoVacio(this.mensaje, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Text(mensaje,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colores.gris)),
        ),
      );
}

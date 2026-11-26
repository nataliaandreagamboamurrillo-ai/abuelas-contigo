import 'package:flutter/material.dart';
import '../models/ejercicio.dart';
import '../services/database_service.dart';
import '../theme.dart';
import '../widgets/tarjeta_item.dart';

class EjerciciosScreen extends StatefulWidget {
  const EjerciciosScreen({super.key});

  @override
  State<EjerciciosScreen> createState() => _EjerciciosScreenState();
}

class _EjerciciosScreenState extends State<EjerciciosScreen> {
  List<int> _hechos = [];

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final h = await DatabaseService.instance.ejerciciosHechos();
    if (!mounted) return;
    setState(() => _hechos = h);
  }

  /// Envía el ejercicio elegido a la pantalla de detalle (dato que viaja)
  /// y, cuando esa pantalla hace pop, recarga los ejercicios hechos.
  Future<void> _abrirDetalle(Ejercicio e) async {
    await Navigator.pushNamed(context, '/ejercicio', arguments: {
      'ejercicio': e,
      'hecho': _hechos.contains(e.id),
    });
    _cargar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicios suaves 🧘')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...Ejercicio.todos.map((e) {
            final hecho = _hechos.contains(e.id);
            return TarjetaItem(
              emoji: e.emoji,
              titulo: hecho ? '${e.nombre} ✓' : e.nombre,
              subtitulo: '${e.minutos} minutos',
              accion: const Icon(Icons.chevron_right, color: Colores.rosa),
              onTap: () => _abrirDetalle(e),
            );
          }),
          const SizedBox(height: 8),
          Center(
              child: Text(
                  'Ejercicios hechos: ${_hechos.length} de ${Ejercicio.todos.length} 🎉')),
        ],
      ),
    );
  }
}

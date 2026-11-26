import 'package:flutter/material.dart';
import '../models/ejercicio.dart';
import '../services/database_service.dart';
import '../theme.dart';

class EjercicioDetalleScreen extends StatefulWidget {
  const EjercicioDetalleScreen({super.key});

  @override
  State<EjercicioDetalleScreen> createState() =>
      _EjercicioDetalleScreenState();
}

class _EjercicioDetalleScreenState extends State<EjercicioDetalleScreen> {
  late Ejercicio _ejercicio;
  late bool _hecho;
  bool _iniciado = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_iniciado) return;
    // Recibe el dato que viajó desde la pantalla anterior.
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    _ejercicio = args['ejercicio'] as Ejercicio;
    _hecho = args['hecho'] as bool;
    _iniciado = true;
  }

  Future<void> _alternar() async {
    await DatabaseService.instance.marcarEjercicio(_ejercicio.id, !_hecho);
    if (!mounted) return;
    setState(() => _hecho = !_hecho);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_ejercicio.nombre)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colores.suave, width: 2),
            ),
            child: Column(children: [
              Text(_ejercicio.emoji, style: const TextStyle(fontSize: 70)),
              Text('⏱ ${_ejercicio.minutos} minutos'),
            ]),
          ),
          const SizedBox(height: 16),
          const Text('Paso a paso',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colores.rosa)),
          const SizedBox(height: 8),
          ...List.generate(
            _ejercicio.pasos.length,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('${i + 1}. ${_ejercicio.pasos[i]}'),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _alternar,
            child: Text(_hecho ? 'Quitar de hechos' : 'Marcar como hecho ✓'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
                foregroundColor: Colores.rosa),
            onPressed: () => Navigator.pop(context), // regresa a la lista
            child: const Text('Volver a la lista'),
          ),
        ],
      ),
    );
  }
}

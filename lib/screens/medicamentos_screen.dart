import 'package:flutter/material.dart';
import '../models/medicamento.dart';
import '../services/database_service.dart';
import '../theme.dart';
import '../widgets/tarjeta_item.dart';

class MedicamentosScreen extends StatefulWidget {
  const MedicamentosScreen({super.key});

  @override
  State<MedicamentosScreen> createState() => _MedicamentosScreenState();
}

class _MedicamentosScreenState extends State<MedicamentosScreen> {
  List<Medicamento> _lista = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final datos = await DatabaseService.instance.listarMedicamentos();
    if (!mounted) return;
    setState(() {
      _lista = datos;
      _cargando = false;
    });
  }

  Future<void> _agregar() async {
    final nuevo = await showDialog<Medicamento>(
      context: context,
      builder: (_) => const _FormMedicamento(),
    );
    if (nuevo == null) return;
    await DatabaseService.instance.insertarMedicamento(nuevo);
    _cargar();
  }

  Future<void> _eliminar(int id) async {
    await DatabaseService.instance.eliminarMedicamento(id);
    _cargar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis medicinas 💊')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _agregar,
        backgroundColor: Colores.rosa,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _lista.isEmpty
              ? const EstadoVacio('Aún no hay medicinas registradas 🌷')
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                  children: _lista
                      .map((m) => TarjetaItem(
                            emoji: '💊',
                            titulo: m.nombre,
                            subtitulo: '${m.dosis} · ⏰ ${m.hora}',
                            accion: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colores.rosa),
                              onPressed: () => _eliminar(m.id!),
                            ),
                          ))
                      .toList(),
                ),
    );
  }
}

/// Formulario con validación para registrar una medicina.
class _FormMedicamento extends StatefulWidget {
  const _FormMedicamento();

  @override
  State<_FormMedicamento> createState() => _FormMedicamentoState();
}

class _FormMedicamentoState extends State<_FormMedicamento> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _dosis = TextEditingController();
  final _hora = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _dosis.dispose();
    _hora.dispose();
    super.dispose();
  }

  Future<void> _elegirHora() async {
    final t = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 8, minute: 0));
    if (t == null) return;
    _hora.text =
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Medicamento(
          nombre: _nombre.text.trim(),
          dosis: _dosis.text.trim(),
          hora: _hora.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    String? requerido(String? v) =>
        (v == null || v.trim().isEmpty) ? 'Este campo es obligatorio' : null;
    return AlertDialog(
      title: const Text('Agregar medicina'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
                controller: _nombre,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: requerido),
            const SizedBox(height: 12),
            TextFormField(
                controller: _dosis,
                decoration: const InputDecoration(labelText: 'Dosis'),
                validator: requerido),
            const SizedBox(height: 12),
            TextFormField(
              controller: _hora,
              readOnly: true,
              onTap: _elegirHora,
              decoration: const InputDecoration(
                  labelText: 'Hora', suffixIcon: Icon(Icons.access_time)),
              validator: requerido,
            ),
          ]),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(110, 48)),
          onPressed: _guardar,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

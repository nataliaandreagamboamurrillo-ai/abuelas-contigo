import 'package:flutter/material.dart';
import '../models/contacto.dart';
import '../services/database_service.dart';
import '../theme.dart';
import '../widgets/tarjeta_item.dart';

class ContactosScreen extends StatefulWidget {
  const ContactosScreen({super.key});

  @override
  State<ContactosScreen> createState() => _ContactosScreenState();
}

class _ContactosScreenState extends State<ContactosScreen> {
  List<Contacto> _lista = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final datos = await DatabaseService.instance.listarContactos();
    if (!mounted) return;
    setState(() {
      _lista = datos;
      _cargando = false;
    });
  }

  Future<void> _agregar() async {
    final nuevo = await showDialog<Contacto>(
      context: context,
      builder: (_) => const _FormContacto(),
    );
    if (nuevo == null) return;
    await DatabaseService.instance.insertarContacto(nuevo);
    _cargar();
  }

  Future<void> _eliminar(int id) async {
    await DatabaseService.instance.eliminarContacto(id);
    _cargar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contactos 💖')),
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
              ? const EstadoVacio('Aún no hay contactos de emergencia 🌷')
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                  children: _lista
                      .map((c) => TarjetaItem(
                            emoji: '💖',
                            titulo: c.nombre,
                            subtitulo: '${c.parentesco} · ${c.telefono}',
                            accion: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colores.rosa),
                              onPressed: () => _eliminar(c.id!),
                            ),
                          ))
                      .toList(),
                ),
    );
  }
}

class _FormContacto extends StatefulWidget {
  const _FormContacto();

  @override
  State<_FormContacto> createState() => _FormContactoState();
}

class _FormContactoState extends State<_FormContacto> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _telefono = TextEditingController();
  final _parentesco = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _telefono.dispose();
    _parentesco.dispose();
    super.dispose();
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Contacto(
          nombre: _nombre.text.trim(),
          telefono: _telefono.text.trim(),
          parentesco: _parentesco.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar contacto'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              controller: _nombre,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Escribe el nombre'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefono,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              validator: (v) => RegExp(r'^[0-9+ ]{7,15}$').hasMatch(v ?? '')
                  ? null
                  : 'Teléfono no válido (7 a 15 números)',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _parentesco,
              decoration: const InputDecoration(labelText: 'Parentesco'),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Escribe el parentesco'
                  : null,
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

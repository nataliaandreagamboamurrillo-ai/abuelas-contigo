import 'dart:async';
import 'package:flutter/material.dart';
import '../models/clima.dart';
import '../services/clima_service.dart';
import '../theme.dart';

enum EstadoClima { cargando, exito, error }

class ClimaScreen extends StatefulWidget {
  const ClimaScreen({super.key});

  @override
  State<ClimaScreen> createState() => _ClimaScreenState();
}

class _ClimaScreenState extends State<ClimaScreen> {
  final _servicio = ClimaService();
  String _ciudad = 'Bogotá';
  EstadoClima _estado = EstadoClima.cargando;
  Clima? _clima;
  String _mensajeError = '';

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    setState(() => _estado = EstadoClima.cargando);
    try {
      final c = await _servicio.obtener(_ciudad);
      if (!mounted) return;
      setState(() {
        _clima = c;
        _estado = EstadoClima.exito;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _estado = EstadoClima.error;
        _mensajeError = e is TimeoutException
            ? 'La consulta tardó demasiado.'
            : 'No pudimos consultar el clima. Revisa tu conexión.';
      });
    }
  }

  Widget _contenido() {
    switch (_estado) {
      case EstadoClima.cargando:
        return const Padding(
          padding: EdgeInsets.all(40),
          child: Center(child: CircularProgressIndicator()),
        );
      case EstadoClima.error:
        return _caja(Column(children: [
          const Text('😿', style: TextStyle(fontSize: 60)),
          const SizedBox(height: 8),
          Text(_mensajeError, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _cargar, child: const Text('Reintentar')),
        ]));
      case EstadoClima.exito:
        final c = _clima!;
        return _caja(Column(children: [
          Text(c.emoji, style: const TextStyle(fontSize: 70)),
          Text('${c.temperatura.round()}°C',
              style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w800,
                  color: Colores.rosa)),
          Text(c.descripcion),
          Text('💨 ${c.viento.round()} km/h · 💧 ${c.humedad}%'),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colores.suave, borderRadius: BorderRadius.circular(18)),
            child: Text('💡 ${c.consejo}', textAlign: TextAlign.center),
          ),
        ]));
    }
  }

  Widget _caja(Widget hijo) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colores.suave, width: 2),
        ),
        child: hijo,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('El clima ⛅')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colores.suave, width: 2),
            ),
            child: DropdownButton<String>(
              value: _ciudad,
              isExpanded: true,
              underline: const SizedBox(),
              items: ClimaService.ciudades.keys
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => _ciudad = v);
                _cargar();
              },
            ),
          ),
          const SizedBox(height: 16),
          _contenido(),
        ],
      ),
    );
  }
}

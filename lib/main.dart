import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/medicamentos_screen.dart';
import 'screens/contactos_screen.dart';
import 'screens/clima_screen.dart';
import 'screens/ejercicios_screen.dart';
import 'screens/ejercicio_detalle_screen.dart';

void main() {
  runApp(const AbuelaContigoApp());
}

class AbuelaContigoApp extends StatelessWidget {
  const AbuelaContigoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abuela Contigo',
      debugShowCheckedModeBanner: false,
      theme: temaRosa(),
      // Rutas con nombre: cada pantalla tiene su "dirección".
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/medicinas': (_) => const MedicamentosScreen(),
        '/contactos': (_) => const ContactosScreen(),
        '/clima': (_) => const ClimaScreen(),
        '/ejercicios': (_) => const EjerciciosScreen(),
        '/ejercicio': (_) => const EjercicioDetalleScreen(),
      },
    );
  }
}

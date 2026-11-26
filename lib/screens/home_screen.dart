import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _medicinas = 0;
  int _contactos = 0;

  @override
  void initState() {
    super.initState();
    _cargarConteos();
  }

  Future<void> _cargarConteos() async {
    final m = await DatabaseService.instance.listarMedicamentos();
    final c = await DatabaseService.instance.listarContactos();
    if (!mounted) return;
    setState(() {
      _medicinas = m.length;
      _contactos = c.length;
    });
  }

  /// Abre una pantalla (push) y, al volver (pop), actualiza los conteos.
  Future<void> _abrir(String ruta) async {
    await Navigator.pushNamed(context, ruta);
    _cargarConteos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Abuela Contigo 🌸')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Colores.rosaClaro, Colores.rosa]),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('¡Hola, abuela!',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                SizedBox(height: 4),
                Text('Aquí tienes todo lo importante de tu día, en un solo lugar.',
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              _Opcion('💊', 'Medicinas', () => _abrir('/medicinas')),
              _Opcion('📞', 'Contactos', () => _abrir('/contactos')),
              _Opcion('⛅', 'Clima', () => _abrir('/clima')),
              _Opcion('🧘', 'Ejercicio', () => _abrir('/ejercicios')),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
                'Tienes $_medicinas medicinas y $_contactos contactos guardados 💗',
                textAlign: TextAlign.center),
          ),
          const SizedBox(height: 12),
          const Text(
            'Esta app es una ayuda y no reemplaza la atención médica ni a un cuidador.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colores.gris),
          ),
        ],
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  final String emoji;
  final String titulo;
  final VoidCallback onTap;
  const _Opcion(this.emoji, this.titulo, this.onTap);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colores.suave, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 42)),
            const SizedBox(height: 6),
            Text(titulo,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

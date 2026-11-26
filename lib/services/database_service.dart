import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/medicamento.dart';
import '../models/contacto.dart';

/// Guarda los datos del problema en SQLite (dentro del dispositivo).
class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get _database async {
    _db ??= await _abrir();
    return _db!;
  }

  Future<Database> _abrir() async {
    final ruta = join(await getDatabasesPath(), 'abuela_contigo.db');
    return openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''CREATE TABLE medicamentos(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT, dosis TEXT, hora TEXT)''');
        await db.execute('''CREATE TABLE contactos(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT, telefono TEXT, parentesco TEXT)''');
        await db.execute(
            'CREATE TABLE ejercicios_hechos(ejercicio_id INTEGER PRIMARY KEY)');
      },
    );
  }

  // ---------- Medicamentos ----------
  Future<List<Medicamento>> listarMedicamentos() async {
    final db = await _database;
    final filas = await db.query('medicamentos', orderBy: 'hora ASC');
    return filas.map(Medicamento.fromMap).toList();
  }

  Future<void> insertarMedicamento(Medicamento m) async {
    final db = await _database;
    await db.insert('medicamentos', m.toMap());
  }

  Future<void> eliminarMedicamento(int id) async {
    final db = await _database;
    await db.delete('medicamentos', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Contactos ----------
  Future<List<Contacto>> listarContactos() async {
    final db = await _database;
    final filas = await db.query('contactos', orderBy: 'nombre ASC');
    return filas.map(Contacto.fromMap).toList();
  }

  Future<void> insertarContacto(Contacto c) async {
    final db = await _database;
    await db.insert('contactos', c.toMap());
  }

  Future<void> eliminarContacto(int id) async {
    final db = await _database;
    await db.delete('contactos', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Ejercicios realizados ----------
  Future<List<int>> ejerciciosHechos() async {
    final db = await _database;
    final filas = await db.query('ejercicios_hechos');
    return filas.map((f) => f['ejercicio_id'] as int).toList();
  }

  Future<void> marcarEjercicio(int id, bool hecho) async {
    final db = await _database;
    if (hecho) {
      await db.insert('ejercicios_hechos', {'ejercicio_id': id},
          conflictAlgorithm: ConflictAlgorithm.ignore);
    } else {
      await db.delete('ejercicios_hechos',
          where: 'ejercicio_id = ?', whereArgs: [id]);
    }
  }
}

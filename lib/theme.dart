import 'package:flutter/material.dart';

/// Paleta rosada de la aplicación.
class Colores {
  static const rosa = Color(0xFFD6336C);
  static const rosaClaro = Color(0xFFF06595);
  static const fondo = Color(0xFFFFF0F6);
  static const suave = Color(0xFFFFD9E8);
  static const texto = Color(0xFF4A1F33);
  static const gris = Color(0xFF8A5A70);
  static const verde = Color(0xFF2F9E6F);
}

ThemeData temaRosa() {
  final borde = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: Colores.suave, width: 2),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colores.rosa, primary: Colores.rosa),
    scaffoldBackgroundColor: Colores.fondo,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colores.fondo,
      foregroundColor: Colores.rosa,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
          fontSize: 24, fontWeight: FontWeight.w800, color: Colores.rosa),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: Colores.texto),
      bodyMedium: TextStyle(fontSize: 18, color: Colores.texto),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colores.rosa,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(54),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: borde,
      enabledBorder: borde,
      focusedBorder: borde.copyWith(
          borderSide: const BorderSide(color: Colores.rosa, width: 2)),
    ),
  );
}

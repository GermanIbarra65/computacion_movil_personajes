import 'package:ejemplo0/vistas/authgate.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App con Firebase', // Título que aparece en el multitarea del celular

      theme: ThemeData(
        // ColorScheme.fromSeed genera una paleta de colores completa
        // a partir de un color semilla (seedColor).
        // Todos los widgets de Material 3 (botones, campos, etc.)
        // usarán automáticamente estos colores.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0), // azul oscuro como base
          brightness: Brightness.light,       // tema claro (no oscuro)
        ),
        useMaterial3: true, // activa los componentes modernos de Material 3
      ),

      // AuthGate es el primer widget que ve el usuario.
      // Decide internamente si mostrar el login o los personajes
      // según si hay sesión activa o no.
      home: const AuthGate(),
    );
  }
}
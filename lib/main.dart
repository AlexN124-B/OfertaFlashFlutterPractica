// S14 · Jueves 3 de diciembre · PMDM UT4 · Práctica «Oferta flash»
import 'package:flutter/material.dart';

import 'screens/oferta_screen.dart';

void main() => runApp(const MiApp());

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frutería La Huerta',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green)),
      home: const OfertaScreen(),
    );
  }
}

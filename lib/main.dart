import 'package:flutter/material.dart';
import 'database/db_helper.dart';
import 'screens/lista_productos.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBHelper.database;
  runApp(const AnglowApp());
}

class AnglowApp extends StatelessWidget {
  const AnglowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anglow · Productos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F4FF),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF7C6EF8),
          surface: Color(0xFFFFFFFF),
        ),
        useMaterial3: true,
      ),
      home: const ListaProductosScreen(),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:formulario/tela1.dart';
import 'package:formulario/tela2.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulario de Cadastro',
      initialRoute: '/',
      routes: {
        '/': (context) => const Tela1(),
        '/tela2': (context) => const Tela2(),
      },
    );
  }
}

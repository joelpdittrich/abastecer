import 'package:flutter/material.dart';
import 'package:primary/a_tela_bemvindo.dart';

class MeuAplicativo extends StatelessWidget {
  const MeuAplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu App',
      theme: ThemeData(
        // Vamos definir um tema escuro para combinar
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const TelaBemVindo(),
    );
  }
}
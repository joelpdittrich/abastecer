import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart' show Lottie;
import 'package:primary/cores.dart';

class TelaBemVindo extends StatelessWidget {
  const TelaBemVindo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. O 'body' NÃO é mais um Stack.
      //    É um Container para dar a cor de fundo
      body: Container(
        // Cor de fundo escura (a mesma do nosso teste A)
        color: Colors.blueGrey[900],
        // Garante que o container preencha a tela
        width: double.infinity,
        height: double.infinity,

        // 2. O 'child' do Container é a nossa Coluna
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 105),

            // 3. Substituímos o Ícone pela sua imagem
            Image.asset(
              'assets/seu_logo.png', // <-- MUDE AQUI para o nome do seu arquivo de imagem
              height: 110, // Podemos definir a altura
              // width: 150, // E a largura, se necessário
            ),

            const Text(
              'Bem-vindo ao Abastecer!',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.normal,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            const Text(
              'Aqui, você pode realizar e visualizar todos os seus registros de forma fácil e rápida',
              style: TextStyle(fontSize: 18, color: Colors.white),
              textAlign: TextAlign.center,
            ),

            // 4. AQUI! Adicionamos o Lottie como um item
            //    normal dentro da Coluna.
            Lottie.asset(
              'assets/minha_animacao.json', // <-- Use o nome do seu arquivo
              // 5. E damos a ele as dimensões corretas!
              width: 353.4,
              height: 343.6,
            ),

            // 'Spacer' empurra os botões para baixo
            const Spacer(),

            // --- BOTÕES NA PARTE DE BAIXO ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100.0),
              child: ElevatedButton(
                // 6. ADICIONAMOS A PROPRIEDADE 'style'
                style: ElevatedButton.styleFrom(
                  // Cor de fundo (Background)
                  backgroundColor: Cores.verde, // Cor verde
                  // Cor do texto (Foreground)
                  foregroundColor: const Color(0xFFFFFFFF), // Cor branca
                  // 8. DEFINIMOS A ALTURA FIXA
                  fixedSize: const Size.fromHeight(55.0),
                ),
                onPressed: () {
                  print('Botão 1 clicado!');
                },
                child: const Text('Abastecer'),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100.0),
              child: ElevatedButton(
                // 7. ADICIONAMOS A PROPRIEDADE 'style'
                style: ElevatedButton.styleFrom(
                  // Cor de fundo (Background)
                  backgroundColor: const Color(0xFF0259d5), // Cor azul
                  // Cor do texto (Foreground)
                  foregroundColor: const Color(0xFFFFFFFF), // Cor branca
                  // 9. DEFINIMOS A ALTURA FIXA
                  fixedSize: const Size.fromHeight(55.0),
                ),
                onPressed: () {
                  print('Botão 2 clicado!');
                },
                child: const Text('Lavação'),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

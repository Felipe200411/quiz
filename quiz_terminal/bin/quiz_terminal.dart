import 'dart:io';

import 'package:quiz_terminal/quiz_terminal.dart';

// Função para ler e validar o nome do jogador (não permite vazio)
String lerNomeJogador() {
  while (true) {
    stdout.write('Digite seu nome para começar: ');
    String? entrada = stdin.readLineSync();

    if (entrada != null && entrada.trim().isNotEmpty) {
      return entrada.trim();
    }
    print('⚠️  Nome inválido! Por favor, digite pelo menos um caractere.\n');
  }
}

// Função para ler e validar a resposta (aceita A, B, C, D em maiúsculo ou minúsculo)
String lerRespostaValida() {
  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    String? entrada = stdin.readLineSync();
    String? resposta = normalizarResposta(entrada);
    if (resposta != null) {
      return resposta;
    }
    print('❌ Entrada inválida! Digite apenas A, B, C ou D.\n');
  }
}

// Função para exibir a mensagem final baseada no desempenho
void exibirResultadoFinal(String nome, int acertos, int total) {
  double percentual = calcularPercentual(acertos, total);

  print('\n==================================================');
  print('🏁 FIM DE JOGO, $nome!');
  print(
    '📊 Pontuação final: $acertos de $total perguntas corretas (${percentual.toStringAsFixed(0)}%).',
  );
  print('==================================================');

  if (acertos == total) {
    print('🏆 PERFEITO! Você gabaritou o quiz! Domínio total do assunto!');
  } else if (percentual >= 70) {
    print('👏 EXCELENTE! Ótimo desempenho, $nome! Você mandou muito bem!');
  } else if (percentual >= 50) {
    print('👍 BOM TRABALHO! Você está no caminho certo, continue praticando!');
  } else {
    print('📚 NÃO DESANIME! Que tal revisar o conteúdo e tentar novamente?');
  }
  print('==================================================\n');
}

void main() {
  print('==================================================');
  print('🎯 BEM-VINDO AO QUIZ DE DEV & WEB!');
  print('==================================================\n');

  String nome = lerNomeJogador();
  final perguntas = obterPerguntas();
  int acertos = 0;

  print('\nOlá, $nome! Vamos começar!\n');

  for (var item in perguntas) {
    print('--------------------------------------------------');
    print(item.enunciado);

    for (var alternativa in item.alternativas) {
      print('  $alternativa');
    }

    print('');
    String respostaUsuario = lerRespostaValida();
    String respostaCorreta = item.respostaCorreta;

    if (respostaUsuario == respostaCorreta) {
      print('✅ Resposta correta!\n');
      acertos++;
    } else {
      print(
        '❌ Resposta incorreta! A alternativa correta era $respostaCorreta.\n',
      );
    }
  }

  exibirResultadoFinal(nome, acertos, perguntas.length);
}

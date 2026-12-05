class Pergunta {
  const Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.respostaCorreta,
  });

  final String enunciado;
  final List<String> alternativas;
  final String respostaCorreta;
}

List<Pergunta> obterPerguntas() {
  return const [
    Pergunta(
      enunciado: 'Qual linguagem de programação é a base do framework Flutter?',
      alternativas: ['A) Java', 'B) Kotlin', 'C) Dart', 'D) Swift'],
      respostaCorreta: 'C',
    ),
    Pergunta(
      enunciado:
          'Qual comando é utilizado no terminal para executar um projeto Dart?',
      alternativas: [
        'A) dart start',
        'B) dart run',
        'C) dart build',
        'D) dart init',
      ],
      respostaCorreta: 'B',
    ),
    Pergunta(
      enunciado: 'O que significa a sigla HTML no desenvolvimento web?',
      alternativas: [
        'A) HyperText Markup Language',
        'B) HighTech Modern Language',
        'C) Hyperlink and Text Management',
        'D) Home Tool Markup Language',
      ],
      respostaCorreta: 'A',
    ),
    Pergunta(
      enunciado: 'Qual protocolo traduz nomes de domínio em endereços IP?',
      alternativas: ['A) HTTP', 'B) FTP', 'C) SSH', 'D) DNS'],
      respostaCorreta: 'D',
    ),
    Pergunta(
      enunciado:
          'Qual comando do Git envia commits locais para o repositório remoto?',
      alternativas: [
        'A) git pull',
        'B) git commit',
        'C) git push',
        'D) git clone',
      ],
      respostaCorreta: 'C',
    ),
    Pergunta(
      enunciado: 'Qual estrutura de repetição percorre elementos de uma lista em Dart?',
      alternativas: [
        'A) if / else',
        'B) switch / case',
        'C) for',
        'D) try / catch',
      ],
      respostaCorreta: 'C',
    ),
  ];
}

String? normalizarResposta(String? entrada) {
  if (entrada == null) {
    return null;
  }

  final resposta = entrada.trim().toUpperCase();
  if (const {'A', 'B', 'C', 'D'}.contains(resposta)) {
    return resposta;
  }

  return null;
}

double calcularPercentual(int acertos, int total) {
  if (total == 0) {
    return 0;
  }
  return acertos / total * 100;
}

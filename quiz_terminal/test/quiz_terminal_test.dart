import 'package:quiz_terminal/quiz_terminal.dart';
import 'package:test/test.dart';

void main() {
  test('o quiz possui pelo menos cinco perguntas', () {
    expect(obterPerguntas().length, greaterThanOrEqualTo(5));
  });

  test('cada pergunta possui quatro alternativas', () {
    for (final pergunta in obterPerguntas()) {
      expect(pergunta.alternativas, hasLength(4));
    }
  });

  test('respostas aceitam maiúsculas e minúsculas', () {
    expect(normalizarResposta('A'), 'A');
    expect(normalizarResposta('b'), 'B');
  });

  test('entradas inválidas são rejeitadas', () {
    expect(normalizarResposta(''), isNull);
    expect(normalizarResposta('E'), isNull);
    expect(normalizarResposta(null), isNull);
  });

  test('percentual do desempenho é calculado corretamente', () {
    expect(calcularPercentual(4, 5), 80);
    expect(calcularPercentual(0, 0), 0);
  });
}

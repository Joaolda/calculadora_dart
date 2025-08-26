import 'dart:io';
import 'package:math_expressions/math_expressions.dart';

void main() {
  print('Calculadora Interativa - Digite uma expressão (ex: 2 + 2 * 3):');
  print('Digite "sair" para encerrar.');

  while (true) {
    stdout.write('> ');
    String? input = stdin.readLineSync();

    if (input == null) continue;

    if (input.toLowerCase() == 'sair') {
      print('Encerrando...');
      break;
    }

    try {
      Parser p = Parser();
      Expression exp = p.parse(input);
      ContextModel cm = ContextModel();
      double result = exp.evaluate(EvaluationType.REAL, cm);
      print('Resultado: $result');
    } catch (e) {
      print('Erro ao interpretar a expressão. Tente novamente.');
    }
  }
}


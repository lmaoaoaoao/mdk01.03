import 'dart:io';
import 'dart:convert';

void initEncoding() {
  stdout.encoding = utf8;
  stdin.lineMode = true;
}

/// Обязательное поле
String readRequired(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync(encoding: utf8)?.trim() ?? '';
    if (input.isNotEmpty) return input;
    stdout.writeln('Это поле обязательно для заполнения!');
  }
}

/// Положительное целое число (> 0)
int readPositiveInt(String label) {
  while (true) {
    final input = readRequired(label);
    final number = int.tryParse(input);
    if (number != null && number > 0) return number;
    stdout.writeln('Должно быть положительное целое число (> 0)!');
  }
}

/// День недели (1-7)
int readDayOfWeek(String label) {
  while (true) {
    final number = readPositiveInt(label);
    if (number >= 1 && number <= 7) return number;
    stdout.writeln('День недели должен быть от 1 до 7!');
  }
}

/// Необязательное поле
String readOptional(String label) {
  stdout.write(label);
  return stdin.readLineSync(encoding: utf8)?.trim() ?? '';
}
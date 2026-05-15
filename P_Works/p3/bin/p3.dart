import 'dart:io';
import 'dart:math';
import 'package:characters/characters.dart';

enum Mood {
  excited('\u{1F60E}', 'взволнованный', 9),
  happy('\u{1F600}', 'счастливый', 8),
  peaceful('\u{1F60C}', 'спокойный', 7),
  tired('\u{1F634}', 'уставший', 5),
  sad('\u{1F622}', 'грустный', 3),
  angry('\u{1F620}', 'сердитый', 6);

  final String emoji;
  final String description;
  final int energy;

  const Mood(this.emoji, this.description, this.energy);
}

// Вспомогательная функция для корректного отображения любого кодового символа (включая эмодзи > 0xFFFF)
String _codePointToString(int codePoint) {
  if (codePoint < 0 || codePoint > 0x10FFFF) {
    return '�';
  }
  if (codePoint <= 0xFFFF) {
    return String.fromCharCode(codePoint);
  }
  // Преобразуем в суррогатную пару UTF-16
  final high = 0xD800 + ((codePoint - 0x10000) >> 10);
  final low = 0xDC00 + ((codePoint - 0x10000) & 0x3FF);
  return String.fromCharCodes([high, low]);
}

void main() {
  print('Введите ваше имя:');
  String? nameInput = stdin.readLineSync();
  String name = (nameInput?.trim().isNotEmpty ?? false) ? nameInput!.trim() : 'Гость';

  print('Генерируем случайное настроение...');

  final random = Random();
  final mood = Mood.values[random.nextInt(Mood.values.length)];

  print('Привет, $name! Твое настроение: ${mood.emoji} ${mood.description} (энергия: ${mood.energy}/10)');

  // Вывод Unicode кодовой точки эмодзи
  if (mood.emoji.runes.isNotEmpty) {
    final codePoint = mood.emoji.runes.first;
    final hex = codePoint.toRadixString(16).toUpperCase();
    print('Юникод вашего эмодзи: U+$hex');
  }

  print('Хотите просмотреть сложные эмодзи? (да/нет):');
  String? answer = stdin.readLineSync()?.trim().toLowerCase();

  if (answer == 'y' || answer == 'yes') {
    print('Введите комбинацию эмодзи:');
    String? input = stdin.readLineSync();

    if (input != null && input.isNotEmpty) {
      print('Анализ строки "$input":');
      print('- 16-битных единиц: ${input.length}');
      print('- Кодовых точек: ${input.runes.length}');
      print('- Реальных символов: ${input.characters.length}');

      print('Подробный вывод юникода:');

      int index = 1;
      for (var rune in input.runes) {
        final symbol = _codePointToString(rune);
        final hex = rune.toRadixString(16).toUpperCase();
        print('Символ $index: $symbol → U+$hex');
        index++;
      }
    }
  }

  print('Спасибо, приходите снова!');
}
import 'package:p1/p1.dart' as p1;
import "dart:io";
import 'dart:math';




void main(List<String> arguments) {

  stdout.write ("Введите тип оператора между числами (1. Арифметические операторы; 2. Операторы сравнения; 3. Логические операторы): ");
  String k=stdin.readLineSync()!;

  switch(k){
      case "1":
        stdout.write ("Введите первое число: ");
        var a = double.parse(stdin.readLineSync()!);

        stdout.write ("Введите второе число: ");
        var b = double.parse(stdin.readLineSync()!);

        var c;

        stdout.write ("Введите номер арифметической операции (1. Сложение; 2. Вычитание; 3. Умножение; 4. Деление; 5 Целочисленное деление; 6. Остаток от деления; 7.Возведение в степень): ");
        String op1=stdin.readLineSync()!;

        switch(op1){
          case "1":
            c = a + b;
            break;
          case "2":
            c = a - b;
            break;
          case "3":
            c = a * b;
            break;
          case "4":
            if (b!=0){c = a / b;}
            else {
              print ("Деление на ноль - невозможно");
              }
            break;
          case "5":
            if (b!=0){c = a ~/ b;}
            else {
              print("Деление на ноль - невозможно");
              }
            break;
          case "6":
            if (b!=0){c = a % b;}
            else {print("Деление на ноль - невозможно");}
            break;
          case "7":
            c = pow(a,b);
            break;
        }
        
        stdout.write ("Результат: ");
        stdout.write (c);
        break;
        
      case "2":
        stdout.write ("Введите первое число: ");
        var a = double.parse(stdin.readLineSync()!);

        stdout.write ("Введите второе число: ");
        var b = double.parse(stdin.readLineSync()!);
        
        var c;

        stdout.write ("Введите номер оператора сравнения (1. Равно; 2. Не равно; 3. Больше; 4. Меньше; 5 Больше или равно; 6. Меньше или равно): ");
        String op2=stdin.readLineSync()!;

        switch(op2){
          case "1":
            c = a == b;
            break;
          case "2":
            c = a != b;
            break;
          case "3":
            c = a > b;
            break;
          case "4":
            c = a < b;
            break;
          case "5":
            c = a >= b;
            break;
          case "6":
            c = a <= b;
            break;
        }
                  
        stdout.write ('Результат: ');
        stdout.write (c);

        break;

      case "3":
        stdout.write ("Введите номер логические операции (1. Логическое И; 2. Логическое ИЛИ; 3. Логическое НЕ): ");
        String op3=stdin.readLineSync()!;

        var c;

          switch(op3){
            case "1" :
              stdout.write("Введите первое значение: ");
              var a = bool.parse(stdin.readLineSync()!);

              stdout.write("Введите второе значение: )");
              var b = bool.parse(stdin.readLineSync()!);

              c = a && b;
              break;
            case "2" :
              stdout.write("Введите первое значение: ");
              var a=bool.parse(stdin.readLineSync()!);

              stdout.write("Введите второе значение: ");
              var b=bool.parse(stdin.readLineSync()!);

              c = a || b;
              break;
            case "3" :
              stdout.write("Введите значение: ");
              var a=bool.parse(stdin.readLineSync()!);
              c = !a;
              break;
        }

        stdout.write ('Результат: ');
        stdout.write (c);
        break;
  }
}
import "dart:io";
import "dart:math";




class Mug {
  double volume = 0;
  double capacity = 300;
}

class Person {

  void drink(Mug mug, double amount) {
    if (mug.volume >= amount) {
      mug.volume -= amount;
      print("'Человек' выпил $amount мл. Осталось: ${mug.volume}");
    } else {
      print("В кружке мало жидкости!");
    }
  }
}

class Drink_main {
  void yo() {
    Mug myMug = Mug();
    Person pers = Person();
    while (true){
      print("что делать будем?");
      print("1. налить воды в стакан");
      print("2. попить воды");
      print("0. выход из программы");
      int v = int.parse(stdin.readLineSync()!);
      if (v == 1) {
        myMug.volume = double.parse(stdin.readLineSync()!);
      } else if (v == 2) {
        pers.drink(myMug, double.parse(stdin.readLineSync()!));          
      } else if (v == 0) {
        break;
      }
    }
  }
}





class Wardrobe {
  List<String> items = [];

  void put(String item) {
    items.add(item);
    print("Положили: $item");
  }

  void take(String item) {
    if (items.contains(item)) {
      items.remove(item);
      print("Забрали: $item");
    } else {
      print("Такой вещи нет: $item");
    }
  }
}

class Wardrobe_main {
  void yo() {
    Wardrobe myWardrobe = Wardrobe();

    while (true){
      print("что делать будем?");
      print("1. положить вещь на полку");
      print("2. взять вещь с полки");
      print("0. выход из программы");
      int v = int.parse(stdin.readLineSync()!);
      if (v == 1) {
        myWardrobe.put(stdin.readLineSync()!);
      } else if (v == 2) {
        myWardrobe.take(stdin.readLineSync()!);
      } else if (v == 0) {
        break;
      }
    }
  }
}





class Plate {
  int weight;
  Plate(this.weight);
}

class Barbell {
  int maxWeight;
  int currentWeightL = 0;
  int currentWeightR = 0;
  
  Barbell(this.maxWeight);

  void addPlateL(Plate plate) {
    if (currentWeightL + plate.weight <= maxWeight) {
      currentWeightL += plate.weight;
      print("Добавили блин ${plate.weight} кг. Всего: $currentWeightL кг");
    } else {
      print("Слишком тяжело! Максимум: $maxWeight кг. Сейчас: $currentWeightL кг");
    }
  }

  void addPlateR(Plate plate) {
    if (currentWeightR + plate.weight <= maxWeight) {
      currentWeightR += plate.weight;
      print("Добавили блин ${plate.weight} кг. Всего: $currentWeightR кг");
    } else {
      print("Слишком тяжело! Максимум: $maxWeight кг. Сейчас: $currentWeightR кг");
    }
  }


}

class Barbell_main {
  void yo() {
    print("выбрать максимум грифа");
    Barbell bar = Barbell(int.parse(stdin.readLineSync()!));

    while (true){
      print("что делать будем?");
      print("1. навесить блин слева");
      print("2. навесить блин справа");
      print("0. выход из программы");
      int v = int.parse(stdin.readLineSync()!);
      if (v == 1) {
          bar.addPlateL(Plate(int.parse(stdin.readLineSync()!)));
      } else if (v == 2) {
          bar.addPlateR(Plate(int.parse(stdin.readLineSync()!)));
      } else if (v == 0) {
        break;
      }
    }
  }
}





class MoneyConverter {
  static double usdToRub = 70.0;
  static double eurToRub = 100.0;

  static double convert(double amount, int from) {
    if (from == 1) {
      return amount * usdToRub;
    } else if (from == 2) {
      return amount / eurToRub;
    }
    else if (from == 3) {
      return amount * eurToRub;
    } else if (from == 4) {
      return amount / eurToRub;
    }
    else if (from == 5) {
      return (amount * usdToRub) / eurToRub;
    } else if (from == 6) {
      return (amount * eurToRub) / usdToRub;
    }
    return 0;
  }
}

class MoneyConverter_main {
  void yo() {
    while (true){
      print("сколько у нас деняк?");
      double amount = double.parse(stdin.readLineSync()!);
      
      print("Конвертировать:");
      print("1. из USD в RUB");
      print("2. из RUB в USD");
      print("3. из EUR в RUB");
      print("4. из RUB в EUR");
      print("5. из USD в EUR");
      print("6. из EUR в USD");
      print("0. выход из программы");
      int v = int.parse(stdin.readLineSync()!);
      if ((v == 1)|(v == 2)|(v == 3)|(v == 4)|(v == 5)|(v == 6)) {
        MoneyConverter.convert(amount, v);
      } else if (v == 0) {
        break;
      }
    }
  }
}





class Arifmetics {
  double value;
  Arifmetics(this.value);

  Arifmetics operator +(Arifmetics other) {
    return Arifmetics(this.value + other.value);
  }
  
  Arifmetics operator -(Arifmetics other) {
    return Arifmetics(this.value - other.value);
  }
  
  Arifmetics operator *(Arifmetics other) {
    return Arifmetics(this.value - other.value);
  }
  
  Arifmetics operator /(Arifmetics other) {
    return Arifmetics(this.value - other.value);
  }
}

class Arifmetics_main {
  void yo() {
  print("Число 'a'?");
  Arifmetics a = Arifmetics(double.parse(stdin.readLineSync()!));

  print("Число 'b'?");
  Arifmetics b = Arifmetics(double.parse(stdin.readLineSync()!));
  
  print("Результат сложения: ${(a + b).value}"); // 15
  
  print("Результат вычитания: ${(a - b).value}"); // 5
  
  print("Результат умножения: ${(a * b).value}"); // 15
  
  print("Результат деления: ${(a / b).value}"); // 5
  }
}




enum CarState {stop,
               drive,
               turn}

class Car {
  CarState state = CarState.stop;

  void start() {
    if (state == CarState.stop) {
    print("Машина поехала");
      state = CarState.drive;
    } else {
    print("Машина и так едет");
    }
  }

  void stop() {
    state = CarState.stop;
    if (state == CarState.stop) {
      print("Машина и так стоит");
    } else {
    print("Машина остановилась");
    }
  }

  void turn() {
    if (state == CarState.drive) {
      state = CarState.turn;
      print("Полицейский разворот оформлен");
    } else {
      print("Сначала заведи машину!");
    }
  }
}

class Car_main {
  void yo() {
    Car car = Car();

    while (true){      
      print("что делаем?");
      print("1. стоим");
      print("2. ЕДЕМ!");
      print("3. полицейский разворот");
      print("0. выход из программы");
      int v = int.parse(stdin.readLineSync()!);
      if (v == 1) {
        car.stop();
      } else if (v == 2) {
        car.start();
      } else if (v == 3) {
        car.turn();
      } else if (v == 0) {
        if (car.state == CarState.drive) {
          print("Сначала остановись шумахер!");
        } else {
          break;
        }
      }
    }
  }
}





















void main() {

        while (true){
        print("что делать будем?");
        print("1. программа 'ВоДиЧкА'");
        print("2. программа 'ШкАф'");
        print("3. программа 'ГрИф'");
        print("4. программа 'ООО `ТМЫВ ДЕНЕГ`'");
        print("6. программа 'ЕдЕм'");
        print("0. выход из программы");
        int v = int.parse(stdin.readLineSync()!);
        if (v == 1) {
          Drink_main DrInK = Drink_main();
          DrInK.yo();
        }
        else if (v == 2) {
          Wardrobe_main WaRdRoBe = Wardrobe_main();
          WaRdRoBe.yo();
        }
        else if (v == 3) {
          Barbell_main BaRbElL = Barbell_main();
          BaRbElL.yo();
        }
        else if (v == 4) {
          MoneyConverter_main ConVeRtOr = MoneyConverter_main();
          ConVeRtOr.yo();
        }
        else if (v == 6) {
          Arifmetics_main ArIfM = Arifmetics_main();
          ArIfM.yo();
        }
        else if (v == 7) {
          Car_main CaR = Car_main();
          CaR.yo();
        }
        else if (v == 0) {
          break;
        }
      }


      
}
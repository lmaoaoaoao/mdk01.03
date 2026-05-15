import 'dart:io';

void main() {
  // Исходные данные: журнал оценок
  final students = ['Иван', 'Мария', 'Пётр', 'Анна', 'Сергей'];
  final subjects = ['Математика', 'Физика', 'Химия', 'История'];

  final grades = [
    [5, 4, 5, 2], // Иван
    [4, 4, 5, 4], // Мария
    [5, 2, 4, 5], // Пётр
    [5, 5, 5, 4], // Анна
    [4, 3, 4, 2]  // Сергей
  ];

  print('=== РАСШИРЕННЫЙ ОТЧЁТ ПО ГРУППЕ ===\n');

  // 1. Сводная таблица с средними баллами
  generateSummaryTable(students, subjects, grades);

  // 2. Поиск по фамилии/имени
  print('\n=== ПОИСК СТУДЕНТА ===');
  searchStudent(students, subjects, grades);

  // 3. Уникальные оценки
  print('\n=== УНИКАЛЬНЫЕ ОЦЕНКИ В ЖУРНАЛЕ ===');
  printUniqueGrades(grades);

  // 4. Макс/мин оценки по предметам
  print('\n=== МАКСИМАЛЬНЫЕ И МИНИМАЛЬНЫЕ ОЦЕНКИ ПО ПРЕДМЕТАМ ===');
  analyzeSubjectGrades(students, subjects, grades);

  // 5. Студенты с одной двойкой
  print('\n=== СТУДЕНТЫ С РОВНО ОДНОЙ ДВОЙКОЙ ===');
  findStudentsWithOneTwo(students, subjects, grades);

  // 6. Предметы с баллом выше среднего
  print('\n=== ПРЕДМЕТЫ С БАЛЛОМ ВЫШЕ ОБЩЕГО СРЕДНЕГО ===');
  findSubjectsAboveAverage(subjects, grades);

  // 7. Статистика по категориям успеваемости
  print('\n=== СТАТИСТИКА ПО КАТЕГОРИЯМ УСПЕВАЕМОСТИ ===');
  analyzePerformanceCategories(students, grades);
}

void generateSummaryTable(List<String> students, List<String> subjects, List<List<int>> grades) {
  final numStudents = students.length;
  final numSubjects = subjects.length;

  // Заголовок таблицы
  stdout.write('${'Студент'.padRight(10)}');
  for (final subject in subjects) {
    stdout.write('${subject.padRight(12)}');
  }
  stdout.write('Средний балл\n');

  // Разделитель
  print('-' * (10 + numSubjects * 12 + 12));

  // Строки студентов
  for (int i = 0; i < numStudents; i++) {
    stdout.write('${students[i].padRight(10)}');
    double sum = 0;
    for (int j = 0; j < numSubjects; j++) {
      stdout.write('${grades[i][j].toString().padRight(12)}');
      sum += grades[i][j];
    }
    final avg = sum / numSubjects;
    stdout.write('${avg.toStringAsFixed(2).padLeft(10)}\n');
  }

  // Последняя строка — средние по предметам
  stdout.write('${'Ср.знач.'.padRight(10)}');
  double totalGroupAvg = 0;
  for (int j = 0; j < numSubjects; j++) {
    double subjectSum = 0;
    for (int i = 0; i < numStudents; i++) {
      subjectSum += grades[i][j];
    }
    final subjectAvg = subjectSum / numStudents;
    totalGroupAvg += subjectAvg;
    stdout.write('${subjectAvg.toStringAsFixed(2).padRight(12)}');
  }
  totalGroupAvg /= numSubjects;
  stdout.write('${totalGroupAvg.toStringAsFixed(2).padLeft(10)}\n');
}

void searchStudent(List<String> students, List<String> subjects, List<List<int>> grades) {
  stdout.write('Введите имя или фамилию студента для поиска: Пётр');


String searchName = "Пётр";
int studentIndex = -1;
  int i = 0;
  for (String student in students) {    
    if (student.toLowerCase() == searchName.toLowerCase()) {
      studentIndex = i;
      break;
    }
    i++;
  }


if (studentIndex == -1) {
  print('Студент не найден.');
  print('Доступные студенты: ${students.join(', ')}');
  return;
}


  final studentName = students[studentIndex];
  final studentGrades = grades[studentIndex];

  print('\nОценки студента $studentName:');
  for (int i = 0; i < subjects.length; i++) {
    print('${subjects[i]}: ${studentGrades[i]}');
  }

  final avgGrade = studentGrades.reduce((a, b) => a + b) / studentGrades.length;
  print('Средний балл: ${avgGrade.toStringAsFixed(2)}');

  String category;
  if (avgGrade >= 4.5) {
    category = 'отличник';
  } else if (avgGrade >= 3.5) {
    category = 'хорошист';
  } else {
    category = 'остальные';
  }
  print('Категория: $category');
}

void printUniqueGrades(List<List<int>> grades) {


  int i2 = 0;
  for (List<int> gradei in grades) {    
    for (int grade in gradei) {    
        if (grade == 2) {
          i2++;
        }
      }
  }

  int i3 = 0;
  for (List<int> gradei in grades) {    
    for (int grade in gradei) {    
        if (grade == 3) {
          i3++;
        }
      }
  }

  int i4 = 0;
  for (List<int> gradei in grades) {    
    for (int grade in gradei) {    
        if (grade == 4) {
          i4++;
        }
      }
  }

  int i5 = 0;
  for (List<int> gradei in grades) {    
    for (int grade in gradei) {    
        if (grade == 5) {
          i5++;
        }
      }
  }


  List<int> uniqueGrades = [2, 3, 4, 5];

  if (i2 != 1){
    uniqueGrades.remove(2);
  }
  if (i3 != 1){
    uniqueGrades.remove(3);
  }
  if (i4 != 1){
    uniqueGrades.remove(4);
  }
  if (i5 != 1){
    uniqueGrades.remove(5);
  }


  print(uniqueGrades.toList().join(', '));


}


void analyzeSubjectGrades(List<String> students, List<String> subjects, List<List<int>> grades) {
  for (int j = 0; j < subjects.length; j++) {
    int maxGrade = 0, minGrade = 6;
    final List<String> maxStudents = [], minStudents = [];

    for (int i = 0; i < grades.length; i++) {
      final grade = grades[i][j];
      if (grade > maxGrade) {
        maxGrade = grade;
        maxStudents.clear();
        maxStudents.add(students[i]);
      } else if (grade == maxGrade) {
        maxStudents.add(students[i]);
      }

      if (grade < minGrade) {
        minGrade = grade;
        minStudents.clear();
        minStudents.add(students[i]);
      } else if (grade == minGrade) {
        minStudents.add(students[i]);
      }
    }

    print('${subjects[j]}:');
    print('  Макс. оценка: $maxGrade (${maxStudents.join(', ')})');
    print('  Мин. оценка: $minGrade (${minStudents.join(', ')})');
  }
}

void findStudentsWithOneTwo(List<String> students, List<String> subjects, List<List<int>> grades) {
  bool found = false;
  for (int i = 0; i < students.length; i++) {
    final studentGrades = grades[i];
    int twoCount = 0;
    String failingSubject = '';

    for (int j = 0; j < studentGrades.length; j++) {
      if (studentGrades[j] == 2) {
        twoCount++;
        failingSubject = subjects[j];
      }
    }

    if (twoCount == 1) {
      print('${students[i]} имеет одну двойку по ${failingSubject}');
      found = true;
    }
  }

  if (!found) {
    print('Студенты с одной двойкой не найдены.');
  }
}

void findSubjectsAboveAverage(List<String> subjects, List<List<int>> grades) {
  final int numStudents = grades.length;
  final int numSubjects = grades[0].length;

  // Общий средний балл по группе
  double totalSum = 0;
  for (final studentGrades in grades) {
    totalSum += studentGrades.reduce((a, b) => a + b);
  }
  final overallAvg = totalSum / (numStudents * numSubjects);

  bool found = false;
  for (int j = 0; j < numSubjects; j++) {
    double subjectSum = 0;
        for (int i = 0; i < numStudents; i++) {
      subjectSum += grades[i][j];
    }
    final subjectAvg = subjectSum / numStudents;

    if (subjectAvg > overallAvg) {
      print('${subjects[j]}: средний балл ${subjectAvg.toStringAsFixed(2)} (выше общего среднего ${overallAvg.toStringAsFixed(2)})');
      found = true;
    }
  }

  if (!found) {
    print('Предметы с баллом выше общего среднего не найдены.');
  }
}

void analyzePerformanceCategories(List<String> students, List<List<int>> grades) {
  int excellentCount = 0, goodCount = 0, othersCount = 0;

  for (int i = 0; i < students.length; i++) {
    final studentGrades = grades[i];
    final avgGrade = studentGrades.reduce((a, b) => a + b) / studentGrades.length;

    if (avgGrade >= 4.5) {
      excellentCount++;
    } else if (avgGrade >= 3.5) {
      goodCount++;
    } else {
      othersCount++;
    }
  }

  print('Отличники: $excellentCount');
  print('Хорошисты: $goodCount');
  print('Остальные: $othersCount');
}

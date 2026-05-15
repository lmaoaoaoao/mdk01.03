# Университетское Расписание

## 📌 Выбранная предметная область

Управление учебным расписанием университета

Система позволяет вести учёт:
- Пользователей (преподаватели, студенты, администраторы, методисты)
- Аудиторий
- Учебных групп
- Дисциплин
- Расписания занятий


## Структура папок
lib/src/
├── cli/
│   └── menu.dart
├── data/
│   ├── rep/
│   │   ├── user_repository.dart
│   │   ├── auditorium_repository.dart
│   │   ├── academic_group_repository.dart
│   │   ├── discipline_repository.dart
│   │   └── schedule_repository.dart
│   └── university_database.dart
└── domain/
    ├── models/
    │   ├── user.dart
    │   ├── auditorium.dart
    │   ├── academic_group.dart
    │   ├── discipline.dart
    │   ├── schedule.dart
    │   └── identity.dart
    └── validation/
        └── input_validation.dart



## Архитектура проекта (Слои)

### 1. Domain Layer (lib/src/domain/)
- Содержит бизнес-модели (User, Auditorium, AcademicGroup, Discipline, Schedule)
- Каждый класс реализует Identity (имеет id)
- Содержит fromMap() для преобразования данных из БД
- Чистые модели данных, независимы от источника хранения

### 2. Data Layer (lib/src/data/)
- UniversityDatabase — класс для работы с SQLite
- Создание таблиц, CRUD-операции
- Изоляция всей логики работы с базой данных

### 3. CLI Layer (lib/src/cli/)
- menu.dart — консольное меню и взаимодействие с пользователем
- Отделение интерфейса от бизнес-логики и данных

Принцип: Каждый слой выполняет свою ответственность (Separation of Concerns).



## Реализованные валидации

### 1. Обязательное текстовое поле + строка не пустая после trim()

```dart
String _readRequired(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    if (input.isNotEmpty) {
      return input;
    }
    stdout.writeln('Поле обязательно для заполнения!');
  }
}
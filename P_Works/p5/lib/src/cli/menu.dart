import 'dart:io';

import '../data/university_database.dart';
import '../domain/modeles/user.dart';
import '../domain/modeles/auditorium.dart';
import '../domain/modeles/academicGroup.dart';
import '../domain/modeles/discipline.dart';
import '../domain/modeles/schedule.dart';

void runMenu(UniversityDatabase db) {
  while (true) {
    stdout.writeln('''
=== УНИВЕРСИТЕТ — Расписание ===

1 — Список пользователей
2 — Добавить пользователя
3 — Удалить пользователя

4 — Список аудиторий
5 — Добавить аудиторию
6 — Удалить аудиторию

7 — Список учебных групп
8 — Добавить группу
9 — Удалить группу

10 — Список дисциплин
11 — Добавить дисциплину
12 — Удалить дисциплину

13 — Расписание
14 — Добавить занятие
15 — Удалить занятие

16 — Показать всё

0 — Выход

Выберите пункт:''');

    final choice = stdin.readLineSync()?.trim() ?? '';

    switch (choice) {
      case '1': _printUsers(db); break;
      case '2': _addUser(db); break;
      case '3': _deleteUser(db); break;

      case '4': _printAuditoriums(db); break;
      case '5': _addAuditorium(db); break;
      case '6': _deleteAuditorium(db); break;

      case '7': _printGroups(db); break;
      case '8': _addGroup(db); break;
      case '9': _deleteGroup(db); break;

      case '10': _printDisciplines(db); break;
      case '11': _addDiscipline(db); break;
      case '12': _deleteDiscipline(db); break;

      case '13': _printSchedule(db); break;
      case '14': _addSchedule(db); break;
      case '15': _deleteSchedule(db); break;

      case '16': _printAll(db); break;

      case '0':
        stdout.writeln('До свидания!');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln('\nНажмите Enter для продолжения...');
    stdin.readLineSync();
  }
}

//  ВАЛИДАЦИИ 

/// Обязательное поле (не пустое после trim)
String _readRequired(String label) {
  while (true) {
    stdout.write(label);
    final input = stdin.readLineSync()?.trim() ?? '';
    if (input.isNotEmpty) return input;
    stdout.writeln('Это поле обязательно для заполнения!');
  }
}

/// Положительное целое число (> 0)
int _readPositiveInt(String label) {
  while (true) {
    final input = _readRequired(label);
    final number = int.tryParse(input);
    if (number != null && number > 0) return number;
    stdout.writeln('Должно быть положительное целое число (> 0)!');
  }
}

/// День недели от 1 до 7
int _readDayOfWeek(String label) {
  while (true) {
    final number = _readPositiveInt(label);
    if (number >= 1 && number <= 7) return number;
    stdout.writeln('День недели должен быть от 1 до 7!');
  }
}

//  USERS 
void _printUsers(UniversityDatabase db) {
  final list = db.users.getAll();
  if (list.isEmpty) return stdout.writeln('Пользователей пока нет.');
  for (var u in list) {
    stdout.writeln('ID: ${u.id} | ${u.fio} | ${u.email} | ${u.role}');
  }
}

void _addUser(UniversityDatabase db) {
  final id = _readRequired('ID пользователя: ');
  final fio = _readRequired('ФИО: ');
  final email = _readRequired('Email: ');
  final login = _readRequired('Логин: ');
  final password = _readRequired('Пароль: ');
  final role = _readRequired('Роль (student/teacher/admin/methodist): ');

  db.users.insert(User(
    id: id,
    fio: fio,
    email: email,
    login: login,
    password: password,
    role: role,
  ));
  stdout.writeln('Пользователь успешно добавлен!');
}

void _deleteUser(UniversityDatabase db) {
  final id = _readRequired('ID пользователя для удаления: ');
  db.users.delete(id);
  stdout.writeln('Пользователь с ID $id удалён (если существовал).');
}

//  AUDITORIUMS 
void _printAuditoriums(UniversityDatabase db) {
  final list = db.auditoriums.getAll();
  if (list.isEmpty) return stdout.writeln('Аудиторий пока нет.');
  for (var a in list) {
    stdout.writeln('ID: ${a.id} | ${a.building}-${a.roomNumber} | ${a.capacity} мест');
  }
}

void _addAuditorium(UniversityDatabase db) {
  final id = _readRequired('ID аудитории: ');
  final room = _readRequired('Номер аудитории: ');
  final building = _readRequired('Корпус: ');
  final capacity = _readPositiveInt('Вместимость (мест): ');
  final type = _readRequired('Тип (lecture/lab/seminar/computer_class, можно пусто): ');

  db.auditoriums.insert(Auditorium(
    id: id,
    roomNumber: room,
    building: building,
    capacity: capacity,
    roomType: type.isEmpty ? null : type,
  ));
  stdout.writeln('Аудитория успешно добавлена!');
}

void _deleteAuditorium(UniversityDatabase db) {
  final id = _readRequired('ID аудитории для удаления: ');
  db.auditoriums.delete(id);
  stdout.writeln('Аудитория удалена (если существовала).');
}

//  ACADEMIC GROUPS 
void _printGroups(UniversityDatabase db) {
  final list = db.groups.getAll();
  if (list.isEmpty) return stdout.writeln('Групп пока нет.');
  for (var g in list) {
    stdout.writeln('ID: ${g.id} | ${g.groupName} | ${g.faculty} | курс: ${g.courseYear ?? "-"}');
  }
}

void _addGroup(UniversityDatabase db) {
  final id = _readRequired('ID группы: ');
  final name = _readRequired('Название группы: ');
  final faculty = _readRequired('Факультет: ');
  final year = _readRequired('Курс (1-6, можно пусто): ');

  db.groups.insert(AcademicGroup(
    id: id,
    groupName: name,
    faculty: faculty,
    courseYear: year.isEmpty ? null : int.tryParse(year),
  ));
  stdout.writeln('Группа успешно добавлена!');
}

void _deleteGroup(UniversityDatabase db) {
  final id = _readRequired('ID группы для удаления: ');
  db.groups.delete(id);
  stdout.writeln('Группа удалена (если существовала).');
}

//  DISCIPLINES 
void _printDisciplines(UniversityDatabase db) {
  final list = db.disciplines.getAll();
  if (list.isEmpty) return stdout.writeln('Дисциплин пока нет.');
  for (var d in list) {
    stdout.writeln('ID: ${d.id} | ${d.title} | ${d.credits ?? "-"} з.е.');
  }
}

void _addDiscipline(UniversityDatabase db) {
  final id = _readRequired('ID дисциплины: ');
  final title = _readRequired('Название дисциплины: ');
  final credits = _readPositiveInt('Количество кредитов: ');

  db.disciplines.insert(Discipline(
    id: id,
    title: title,
    credits: credits,
  ));
  stdout.writeln('Дисциплина успешно добавлена!');
}

void _deleteDiscipline(UniversityDatabase db) {
  final id = _readRequired('ID дисциплины для удаления: ');
  db.disciplines.delete(id);
  stdout.writeln('Дисциплина удалена (если существовала).');
}

//  SCHEDULE 
void _printSchedule(UniversityDatabase db) {
  final list = db.schedules.getAll();
  if (list.isEmpty) return stdout.writeln('Записей в расписании пока нет.');
  for (var s in list) {
    stdout.writeln(
        'ID: ${s.id} | Дисц:${s.disciplineId} | Группа:${s.groupId} | День:${s.dayOfWeek} | ${s.startTime}-${s.endTime}');
  }
}

void _addSchedule(UniversityDatabase db) {
  final id = _readRequired('ID записи: ');
  final discId = _readRequired('ID дисциплины: ');
  final groupId = _readRequired('ID группы: ');
  final day = _readDayOfWeek('День недели (1-7): ');
  final start = _readRequired('Время начала (HH:MM): ');
  final end = _readRequired('Время окончания (HH:MM): ');

  db.schedules.insert(Schedule(
    id: id,
    disciplineId: discId,
    groupId: groupId,
    dayOfWeek: day,
    startTime: start,
    endTime: end,
    status: 'planned',
  ));
  stdout.writeln('Занятие успешно добавлено в расписание!');
}

void _deleteSchedule(UniversityDatabase db) {
  final id = _readRequired('ID занятия для удаления: ');
  db.schedules.delete(id);
  stdout.writeln('Занятие удалено (если существовало).');
}

//  ВСЁ ВМЕСТЕ 
void _printAll(UniversityDatabase db) {
  stdout.writeln('=== ПОЛЬЗОВАТЕЛИ ==='); _printUsers(db);
  stdout.writeln('\n=== АУДИТОРИИ ==='); _printAuditoriums(db);
  stdout.writeln('\n=== УЧЕБНЫЕ ГРУППЫ ==='); _printGroups(db);
  stdout.writeln('\n=== ДИСЦИПЛИНЫ ==='); _printDisciplines(db);
  stdout.writeln('\n=== РАСПИСАНИЕ ==='); _printSchedule(db);
}
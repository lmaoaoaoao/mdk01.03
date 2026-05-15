import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import 'rep/user_repository.dart';
import 'rep/auditorium_repository.dart';
import 'rep/academic_group_repository.dart';
import 'rep/discipline_repository.dart';
import 'rep/schedule_repository.dart';

class UniversityDatabase {
  late final Database _sqlite;

  late final UserRepository users;
  late final AuditoriumRepository auditoriums;
  late final AcademicGroupRepository groups;
  late final DisciplineRepository disciplines;
  late final ScheduleRepository schedules;

  UniversityDatabase(String filePath) {
    _sqlite = sqlite3.open(filePath);
    _createTables();
    _initRepositories();
  }

  factory UniversityDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'university.db');
    return UniversityDatabase(filePath);
  }

  void _createTables() {
    // Пользователи
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY,
        fio TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        login TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        role TEXT NOT NULL DEFAULT 'student',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
      );
    ''');

    // Аудитории
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS auditoriums (
        id INTEGER PRIMARY KEY,
        room_number TEXT NOT NULL,
        building TEXT NOT NULL,
        capacity INTEGER NOT NULL CHECK (capacity > 0),
        room_type TEXT,
        has_equipment TEXT,
        UNIQUE(building, room_number)
      );
    ''');

    // Учебные группы
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS academic_groups (
        id INTEGER PRIMARY KEY,
        group_name TEXT UNIQUE NOT NULL,
        course_year INTEGER CHECK (course_year BETWEEN 1 AND 6),
        faculty TEXT NOT NULL,
        curator_id INTEGER,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (curator_id) REFERENCES users(id) ON DELETE SET NULL
      );
    ''');

    // Дисциплины
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS disciplines (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT,
        credits INTEGER CHECK (credits > 0),
        owner_id INTEGER,
        FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE SET NULL
      );
    ''');

    // Расписание
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS schedule (
        id INTEGER PRIMARY KEY,
        discipline_id INTEGER NOT NULL,
        teacher_id INTEGER,
        group_id INTEGER NOT NULL,
        room_id INTEGER,
        day_of_week INTEGER NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
        start_time TEXT NOT NULL,
        end_time TEXT NOT NULL,
        lesson_type TEXT,
        status TEXT DEFAULT 'planned',
        FOREIGN KEY (discipline_id) REFERENCES disciplines(id) ON DELETE CASCADE,
        FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL,
        FOREIGN KEY (group_id) REFERENCES academic_groups(id) ON DELETE CASCADE,
        FOREIGN KEY (room_id) REFERENCES auditoriums(id) ON DELETE SET NULL,
        CHECK (start_time < end_time)
      );
    ''');
  }

  void _initRepositories() {
    users = UserRepository(_sqlite);
    auditoriums = AuditoriumRepository(_sqlite);
    groups = AcademicGroupRepository(_sqlite);
    disciplines = DisciplineRepository(_sqlite);
    schedules = ScheduleRepository(_sqlite);
  }

  void close() {
    _sqlite.dispose();
  }
}
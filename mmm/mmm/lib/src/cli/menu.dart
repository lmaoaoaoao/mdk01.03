import 'dart:io';

import '../data/salon_database.dart';
import '../domain/appointment.dart';
import '../domain/beauty_service.dart';
import '../domain/client.dart';

void runMenu(SalonDatabase db) {
  while (true) {
    stdout.writeln('''
--- Салон ---
1 — список клиентов
2 — добавить клиента
3 — удалить клиента по id
4 — список услуг
5 — добавить услугу
6 — удалить услугу по id
7 — список записей
8 — добавить запись
9 — удалить запись по id
10 — показать всё из базы (как таблицы в консоли)
0 — выход
Выберите пункт:''');

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printClients(db);
        break;
      case '2':
        _addClient(db);
        break;
      case '3':
        _deleteClient(db);
        break;
      case '4':
        _printServices(db);
        break;
      case '5':
        _addService(db);
        break;
      case '6':
        _deleteService(db);
        break;
      case '7':
        _printAppointments(db);
        break;
      case '8':
        _addAppointment(db);
        break;
      case '9':
        _deleteAppointment(db);
        break;
      case '10':
        _printAllFromDb(db);
        break;
      case '0':
        stdout.writeln('До свидания.');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _printClients(SalonDatabase db) {
  final list = db.getAllClients();
  if (list.isEmpty) {
    stdout.writeln('Клиентов нет.');
    return;
  }
  for (final c in list) {
    stdout.writeln('id: ${c.id} | ${c.name} | ${c.phone}');
  }
}

void _printServices(SalonDatabase db) {
  final list = db.getAllServices();
  if (list.isEmpty) {
    stdout.writeln('Услуг нет.');
    return;
  }
  for (final s in list) {
    stdout.writeln('id: ${s.id} | ${s.title} | ${s.price} ₽ | ${s.durationMinutes} мин');
  }
}

void _printAppointments(SalonDatabase db) {
  final list = db.getAllAppointments();
  if (list.isEmpty) {
    stdout.writeln('Записей нет.');
    return;
  }
  for (final a in list) {
    stdout.writeln(
      'id: ${a.id} | клиент: ${a.clientId} | услуга: ${a.serviceId} | ${a.time.toLocal()}',
    );
  }
}

void _printAllFromDb(SalonDatabase db) {
  stdout.writeln('Клиенты');
  _printClients(db);
  stdout.writeln(' Услуги');
  _printServices(db);
  stdout.writeln(' Записи ');
  _printAppointments(db);
}

void _addClient(SalonDatabase db) {
  final id = _read('id клиента: ');
  final name = _read('имя: ');
  final phone = _read('телефон: ');

  db.insertClient(Client(id: id, name: name, phone: phone));
  stdout.writeln('Клиент сохранён.');
}

void _deleteClient(SalonDatabase db) {
  final id = _read('id клиента для удаления: ');
  db.deleteClient(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addService(SalonDatabase db) {
  final id = _read('id услуги: ');
  final title = _read('название: ');
  final price = double.parse(_read('цена (число): ').replaceAll(',', '.'));
  final duration = int.parse(_read('длительность в минутах: '));

  db.insertService(
    BeautyService(
      id: id,
      title: title,
      price: price,
      durationMinutes: duration,
    ),
  );
  stdout.writeln('Услуга сохранена.');
}

void _deleteService(SalonDatabase db) {
  final id = _read('id услуги для удаления: ');
  db.deleteService(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addAppointment(SalonDatabase db) {
  stdout.writeln('Доступные клиенты:');
  _printClients(db);
  stdout.writeln('Доступные услуги:');
  _printServices(db);

  final id = _read('id записи: ');
  final clientId = _read('id клиента: ');
  final serviceId = _read('id услуги: ');
  final timeString = _read(
    'дата и время (например 2026-05-07 14:30 или 2026-05-07T14:30:00): ',
  );
  final parsedTime = DateTime.parse(timeString);

  db.insertAppointment(
    Appointment(
      id: id,
      clientId: clientId,
      serviceId: serviceId,
      time: parsedTime,
    ),
  );
  stdout.writeln('Запись сохранена.');
}

void _deleteAppointment(SalonDatabase db) {
  final id = _read('id записи для удаления: ');
  db.deleteAppointment(id);
  stdout.writeln('Готово (если id был в базе).');
}

String _read(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim() ?? '';
}

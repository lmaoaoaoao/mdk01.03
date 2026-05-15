import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../domain/appointment.dart';
import '../domain/beauty_service.dart';
import '../domain/client.dart';

class SalonDatabase {
  final Database _sqlite;

  SalonDatabase(String filePath) : _sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  factory SalonDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'salon.db');
    return SalonDatabase(filePath);
  }

  void _createTables() {
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS clients (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        phone TEXT NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS services (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        durationMinutes INTEGER NOT NULL
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS appointments (
        id TEXT PRIMARY KEY,
        clientId TEXT NOT NULL,
        serviceId TEXT NOT NULL,
        time TEXT NOT NULL,
        FOREIGN KEY (clientId) REFERENCES clients(id) ON DELETE CASCADE,
        FOREIGN KEY (serviceId) REFERENCES services(id) ON DELETE CASCADE
      );
    ''');
  }

  void insertClient(Client client) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO clients(id,name,phone) VALUES(?,?,?)',
      [client.id, client.name, client.phone],
    );
  }

  List<Client> getAllClients() {
    final rows = _sqlite.select('SELECT id,name,phone FROM clients');
    return rows.map((row) => Client.fromMap(row)).toList();
  }

  Client? getClientById(String id) {
    final rows = _sqlite.select(
      'SELECT id,name,phone FROM clients WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Client.fromMap(rows.first) : null;
  }

  void deleteClient(String id) {
    _sqlite.execute('DELETE FROM clients WHERE id=?', [id]);
  }

  void insertService(BeautyService service) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO services(id,title,price,durationMinutes) VALUES(?,?,?,?)',
      [service.id, service.title, service.price, service.durationMinutes],
    );
  }

  List<BeautyService> getAllServices() {
    final rows = _sqlite.select(
      'SELECT id,title,price,durationMinutes FROM services',
    );
    return rows.map((row) => BeautyService.fromMap(row)).toList();
  }

  BeautyService? getServiceById(String id) {
    final rows = _sqlite.select(
      'SELECT id,title,price,durationMinutes FROM services WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? BeautyService.fromMap(rows.first) : null;
  }

  void deleteService(String id) {
    _sqlite.execute('DELETE FROM services WHERE id=?', [id]);
  }

  void insertAppointment(Appointment appointment) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO appointments(id,clientId,serviceId,time) VALUES(?,?,?,?)',
      [
        appointment.id,
        appointment.clientId,
        appointment.serviceId,
        appointment.time.toIso8601String(),
      ],
    );
  }

  List<Appointment> getAllAppointments() {
    final rows = _sqlite.select(
      'SELECT id,clientId,serviceId,time FROM appointments',
    );
    return rows.map((row) => Appointment.fromMap(row)).toList();
  }

  Appointment? getAppointmentById(String id) {
    final rows = _sqlite.select(
      'SELECT id,clientId,serviceId,time FROM appointments WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Appointment.fromMap(rows.first) : null;
  }

  void deleteAppointment(String id) {
    _sqlite.execute('DELETE FROM appointments WHERE id=?', [id]);
  }

  void close() {
    _sqlite.dispose();
  }
}

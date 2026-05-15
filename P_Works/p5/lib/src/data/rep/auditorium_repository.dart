import 'package:sqlite3/sqlite3.dart';
import '../../domain/modeles/auditorium.dart';

class AuditoriumRepository {
  final Database _db;

  AuditoriumRepository(this._db);

  void insert(Auditorium auditorium) {
    _db.execute(
      'INSERT OR REPLACE INTO auditoriums(id,room_number,building,capacity,room_type,has_equipment) VALUES(?,?,?,?,?,?)',
      [int.tryParse(auditorium.id), auditorium.roomNumber, auditorium.building, auditorium.capacity, auditorium.roomType, auditorium.hasEquipment],
    );
  }

  List<Auditorium> getAll() {
    final rows = _db.select('SELECT * FROM auditoriums');
    return rows.map((row) => Auditorium.fromMap(row)).toList();
  }

  void delete(String id) {
    _db.execute('DELETE FROM auditoriums WHERE id = ?', [int.tryParse(id)]);
  }
}
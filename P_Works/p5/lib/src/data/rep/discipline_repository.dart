import 'package:sqlite3/sqlite3.dart';
import '../../domain/modeles/discipline.dart';

class DisciplineRepository {
  final Database _db;

  DisciplineRepository(this._db);

  void insert(Discipline discipline) {
    _db.execute(
      'INSERT OR REPLACE INTO disciplines(id,title,description,credits,owner_id) VALUES(?,?,?,?,?)',
      [int.tryParse(discipline.id), discipline.title, discipline.description, discipline.credits, int.tryParse(discipline.ownerId ?? '')],
    );
  }

  List<Discipline> getAll() {
    final rows = _db.select('SELECT * FROM disciplines');
    return rows.map((row) => Discipline.fromMap(row)).toList();
  }

  void delete(String id) {
    _db.execute('DELETE FROM disciplines WHERE id = ?', [int.tryParse(id)]);
  }
}
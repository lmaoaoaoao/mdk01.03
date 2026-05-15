import 'package:sqlite3/sqlite3.dart';
import '../../domain/modeles/academicGroup.dart';

class AcademicGroupRepository {
  final Database _db;

  AcademicGroupRepository(this._db);

  void insert(AcademicGroup group) {
    _db.execute(
      'INSERT OR REPLACE INTO academic_groups(id,group_name,course_year,faculty,curator_id) VALUES(?,?,?,?,?)',
      [int.tryParse(group.id), group.groupName, group.courseYear, group.faculty, int.tryParse(group.curatorId ?? '')],
    );
  }

  List<AcademicGroup> getAll() {
    final rows = _db.select('SELECT * FROM academic_groups');
    return rows.map((row) => AcademicGroup.fromMap(row)).toList();
  }

  void delete(String id) {
    _db.execute('DELETE FROM academic_groups WHERE id = ?', [int.tryParse(id)]);
  }
}
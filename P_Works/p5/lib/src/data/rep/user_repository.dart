import 'package:sqlite3/sqlite3.dart';
import '../../domain/modeles/user.dart';

class UserRepository {
  final Database _db;

  UserRepository(this._db);

  void insert(User user) {
    _db.execute(
      'INSERT OR REPLACE INTO users(id,fio,email,login,password,role) VALUES(?,?,?,?,?,?)',
      [int.tryParse(user.id), user.fio, user.email, user.login, user.password, user.role],
    );
  }

  List<User> getAll() {
    final rows = _db.select('SELECT * FROM users');
    return rows.map((row) => User.fromMap(row)).toList();
  }

  void delete(String id) {
    _db.execute('DELETE FROM users WHERE id = ?', [int.tryParse(id)]);
  }
}
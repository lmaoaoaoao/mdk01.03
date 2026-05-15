import 'package:sqlite3/sqlite3.dart';
import '../../domain/modeles/schedule.dart';

class ScheduleRepository {
  final Database _db;

  ScheduleRepository(this._db);

  void insert(Schedule schedule) {
    _db.execute(
      '''INSERT OR REPLACE INTO schedule(
        id, discipline_id, teacher_id, group_id, room_id, 
        day_of_week, start_time, end_time, lesson_type, status
      ) VALUES(?,?,?,?,?,?,?,?,?,?)''',
      [
        int.tryParse(schedule.id),
        int.tryParse(schedule.disciplineId),
        int.tryParse(schedule.teacherId ?? ''),
        int.tryParse(schedule.groupId),
        int.tryParse(schedule.roomId ?? ''),
        schedule.dayOfWeek,
        schedule.startTime,
        schedule.endTime,
        schedule.lessonType,
        schedule.status,
      ],
    );
  }

  List<Schedule> getAll() {
    final rows = _db.select('SELECT * FROM schedule');
    return rows.map((row) => Schedule.fromMap(row)).toList();
  }

  void delete(String id) {
    _db.execute('DELETE FROM schedule WHERE id = ?', [int.tryParse(id)]);
  }
}
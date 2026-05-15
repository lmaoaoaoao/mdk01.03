import '../modeles/identity.dart';

class Schedule implements Identity {
  @override
  final String id;
  final String disciplineId;
  final String? teacherId;
  final String groupId;
  final String? roomId;
  final int dayOfWeek;
  final String startTime;   // TIME храним как String
  final String endTime;
  final String? lessonType;
  final String status;

  const Schedule({
    required this.id,
    required this.disciplineId,
    this.teacherId,
    required this.groupId,
    this.roomId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    this.lessonType,
    required this.status,
  });

  factory Schedule.fromMap(Map<String, dynamic> map) {
    return Schedule(
      id: map['id'].toString(),
      disciplineId: map['discipline_id'].toString(),
      teacherId: map['teacher_id']?.toString(),
      groupId: map['group_id'].toString(),
      roomId: map['room_id']?.toString(),
      dayOfWeek: map['day_of_week'] as int,
      startTime: map['start_time'] as String,
      endTime: map['end_time'] as String,
      lessonType: map['lesson_type'] as String?,
      status: map['status'] as String,
    );
  }
}
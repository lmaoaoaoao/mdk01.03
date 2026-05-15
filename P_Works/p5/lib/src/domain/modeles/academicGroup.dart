import 'identity.dart';

class AcademicGroup implements Identity {
  @override
  final String id;
  final String groupName;
  final int? courseYear;
  final String faculty;
  final String? curatorId;

  const AcademicGroup({
    required this.id,
    required this.groupName,
    this.courseYear,
    required this.faculty,
    this.curatorId,
  });

  factory AcademicGroup.fromMap(Map<String, dynamic> map) {
    return AcademicGroup(
      id: map['id'].toString(),
      groupName: map['group_name'] as String,
      courseYear: map['course_year'] as int?,
      faculty: map['faculty'] as String,
      curatorId: map['curator_id']?.toString(),
    );
  }
}
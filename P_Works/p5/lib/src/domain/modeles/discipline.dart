import '../modeles/identity.dart';

class Discipline implements Identity {
  @override
  final String id;
  final String title;
  final String? description;
  final int? credits;
  final String? ownerId;

  const Discipline({
    required this.id,
    required this.title,
    this.description,
    this.credits,
    this.ownerId,
  });

  factory Discipline.fromMap(Map<String, dynamic> map) {
    return Discipline(
      id: map['id'].toString(),
      title: map['title'] as String,
      description: map['description'] as String?,
      credits: map['credits'] as int?,
      ownerId: map['owner_id']?.toString(),
    );
  }
}
import '../modeles/identity.dart';

class Auditorium implements Identity {
  @override
  final String id;
  final String roomNumber;
  final String building;
  final int capacity;
  final String? roomType;
  final String? hasEquipment;

  const Auditorium({
    required this.id,
    required this.roomNumber,
    required this.building,
    required this.capacity,
    this.roomType,
    this.hasEquipment,
  });

  factory Auditorium.fromMap(Map<String, dynamic> map) {
    return Auditorium(
      id: map['id'].toString(),
      roomNumber: map['room_number'] as String,
      building: map['building'] as String,
      capacity: map['capacity'] as int,
      roomType: map['room_type'] as String?,
      hasEquipment: map['has_equipment'] as String?,
    );
  }
}
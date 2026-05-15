import 'identity.dart';

class Appointment implements Identity {
  @override
  final String id;
  final String clientId;
  final String serviceId;
  final DateTime time;

  const Appointment({
    required this.id,
    required this.clientId,
    required this.serviceId,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'clientId': clientId,
        'serviceId': serviceId,
        'time': time.toIso8601String(),
      };

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] as String,
      clientId: map['clientId'] as String,
      serviceId: map['serviceId'] as String,
      time: DateTime.parse(map['time'] as String),
    );
  }
}

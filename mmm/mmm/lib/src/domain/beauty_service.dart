import 'identity.dart';

class BeautyService implements Identity {
  @override
  final String id;
  final String title;
  final double price;
  final int durationMinutes;

  const BeautyService({
    required this.id,
    required this.title,
    required this.price,
    required this.durationMinutes,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'price': price,
        'durationMinutes': durationMinutes,
      };

  factory BeautyService.fromMap(Map<String, dynamic> map) {
    return BeautyService(
      id: map['id'] as String,
      title: map['title'] as String,
      price: _asDouble(map['price']),
      durationMinutes: _asInt(map['durationMinutes']),
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }

  @override
  String toString() => '$title - $price, $durationMinutes мин';
}

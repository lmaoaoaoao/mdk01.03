import 'identity.dart';

class User implements Identity {
  @override
  final String id;
  final String fio;
  final String email;
  final String login;
  final String password;
  final String role;
  final DateTime? createdAt;

  const User({
    required this.id,
    required this.fio,
    required this.email,
    required this.login,
    required this.password,
    required this.role,
    this.createdAt,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'].toString(),
      fio: map['fio'] as String,
      email: map['email'] as String,
      login: map['login'] as String,
      password: map['password'] as String,
      role: map['role'] as String,
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at'] as String) 
          : null,
    );
  }
}
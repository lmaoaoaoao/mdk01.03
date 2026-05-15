import 'package:sqlite3/sqlite3.dart';
import 'package:path/path.dart' as p;

abstract class Id{
  String get id;
}

class Client implements Id{
  @override
  final String id;
  final String name;
  final String phone;

  const Client({required this.id, required this.name, required this.phone});

  Map<String,dynamic> toMap()=>{
  "id":id,
  "name": name,
  "phone":phone
  };

  factory Client. from(Map<String,dynamic> map){
    return Client(
      id: map["id"] as String,
      name:map["name"] as String,
      phone: map ["phone"] as String,
      );
  }
}
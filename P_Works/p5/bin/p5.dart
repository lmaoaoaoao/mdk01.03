import 'dart:io';

import 'package:p5/p5.dart' as p5;
import 'dart:convert';

import 'package:p5/src/domain/validation/input_validation.dart';

void main(List<String> arguments) {
  initEncoding();

  stdout.encoding = utf8;  
  stdin.lineMode = true;

  final db = p5.UniversityDatabase.inApp();
  try {
    p5.runMenu(db);
  } finally {
    db.close();
  }
}
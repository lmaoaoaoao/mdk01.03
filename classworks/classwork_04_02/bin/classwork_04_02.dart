import 'package:classwork_04_02/classwork_04_02.dart' as classwork_04_02;
import "dart:io";
import 'dart:math';



void main(List<String> arguments) {
  print('Hello world: ${classwork_04_02.calculate()}!');

  String a = "Ivan Petrov";
  String a1 = 'Ivan';
  String a2 = """Ivan""";
  String a3 = '''Ivan''';

  //a[0] = "n";

  String str = "P" + a.substring(1);
  print (str);
  
  print(str.toUpperCase());
  print(str.toLowerCase());
  print(a + " " + a1);
  
  
  print(a*10);
  
  print (a.compareTo(a1)); //1 a<a1
  print (a1.compareTo(a)); //-1 a>a1
  print (a.compareTo(a)); //0 a>a1
  
  
  
  print (str.contains("p")); //false
  print (str.contains("P")); //true
  
  
  
  print(str.indexOf('P')); //0
  print(str.lastIndexOf('P')); //5


  
  String str1 = " Dart ";
  print (str1.trim());
  print (str1.trimLeft());
  print (str1.trimRight());
  
  
  
  print (str1.split("")); //[ , D, a, r, t,  ]
  print (str1.split(" ")); //[, Dart, ]
  
  
  
  print (str1.length); //6
  
  
  
  print (str1.isEmpty);
  print (str1.isNotEmpty);


    
  String a7 = "I lern Java";
  print (a7.replaceAll("Java", "Dart"));


}

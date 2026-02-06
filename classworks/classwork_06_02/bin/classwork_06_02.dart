import 'package:classwork_06_02/classwork_06_02.dart' as classwork_06_02;
import "dart:io";
import 'dart:math';


void main(List<String> arguments) {
  print('Hello world: ${classwork_06_02.calculate()}!');



  // if (bool)
  //   {

  //   }



  int a = 7;
  int b = 7;




  if (a>b)      {print ("a>b");}
  else if (a<b) {print ("a>b");}
  else          {print ("a=b");}

  switch (a) {
    case 1:
      print ("a=1");
      break;
    case 2:
      print ("a=2");
      break;
    case 3:
      print ("a=3");
      a++;
      continue n4;
    n4: case 4:
      print ("a=4");
      break;
    default:
      print ("a!=1 a!=2 a!=3 a!=4");
      break;
  }




  // первый операнд (условие) ? второй  операнд : третий операнд

  double v = 9;
  double d = 6;


  double c=v>d? v-d : v/d;
  v>d? print(v-d) : print(v/d);


}

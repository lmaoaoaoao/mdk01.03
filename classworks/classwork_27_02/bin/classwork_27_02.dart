//-----------ЦИКЛЫ-------------
 void main(){
        //for (инициализация; условие; изменение) {
    // тело цикла
  //}
  for(int i =1;i <= 5; i++){
    print(i);
  }

  //если нужно сделать цикл в обратном порядке:
  for(int i =1;i <= 5;i++){
    print(i);
  }

  //дальше цикл шагом
  for(int i=2;i <= 20; i+=2){
    print(i);//только четные числа
  }

  //цикл итерация от 1 до 5
  //таблица умножения от 1 до 5 
  for(int i=1;i <= 5;i++){
    for(int j=1;j <= 5;j++){
    int a=i*j;
      print("${i}*${j}=${a}");
    }
  }

  //сумма числк от 1 до 10 с помощью FOR:
  int sum=0;
  for(int i=1;i <= 10;sum+=i, i++);
  print(sum);

//ЦИКЛ FOR IN С ПОМОЩЬЮ СПИСКА И СЛОВАРЯ:
  //for(тип и переменная in коллекция){
    //тело цикла
  //}
  List<int> list=[1,2,3,4];
  for(var numb in list){
    print(numb);
  }

  //выводит все элементы из спика
  Set<String> set={"яблоко","вода","лимонад"};

  for (var i in set){
    print(i);
  }

  //другой способ: 
  for(int i=0;i<set. length; i++){
    print(i);
  }

  String dart="Dart";
  for (var da in dart.split("") ){
    print(da);
  }

  List<String> list1=["первый","второй","третий"];
  for(var l in list1.asMap().entries){
    print("${l.key}, ${l.value}");
  }

  int i=1;
  while(i <= 5){
    print(i);
    break;
  }

  int number=1000;
  while(number >= 1000){
    print(number);
    number~/=2;
  }



  while(true){
    print ("бесконечный цикл");
    break;
  }

  int w=0;
  do{
    w++;
    print(w);
  }while(w <= 5);








}
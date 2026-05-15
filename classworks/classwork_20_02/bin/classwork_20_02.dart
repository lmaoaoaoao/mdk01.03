
void main() {
  
List list = [1,2,3,"f"];

List <int> s=[1,2,3,4];
List <String> dstr=["a","b","c","d"];

List<int?> fil=List.filled (5,null );
List<int> num=List.filled(5,0);

List<int> d1=List.generate(5, (int x)=> x*2);
print(d1);

List<int> f=List.from(s);
print(f);

const List<int> d3=[1,2];
final d4;
d4=[3,5];

List<int> s1=[1,2,3,4];
print(s1[0]);
// print(s1[-1]);
print(s1.first);
print(s1.last);


print(s1.elementAt(2));


print(s1.length);
print(s1.reversed);
print(s1.isEmpty);
print(s1.isNotEmpty);
// print(s1.single);




s1.add(4);
s1.addAll([3,4,5]);
print(s1);


s1.insert(1, 3);
print(s1);


s1.insertAll(1, [3,4,5]);
print(s1);


print(s1.remove(3));
print(s1);


print(s1.removeLast());
print(s1);


s1.removeWhere((element) => element%2==0);
print(s1);


s1.clear();
print(s1);


List<int> s2=[1,2,3,4,5];

s2[0]=3;
print(s2);

s2.fillRange(1, 3, 0);
print (s2);


print(s2.indexOf(2));
print(s2.indexOf(3));
print(s2.indexOf(5));




print(s2.contains(3));
print(s2.contains(6));



List<int> f1=[1,2,3,4];
print(f1.any((x)=> x>2));
print(f1);

print(f1.every((x)=> x>2));
print(f1);



print(f1.sublist(1,3));
print(f1.sublist(2));


List<int> f2=[...f1,4,5];
print(f2);

List<int> f3=[4,5,...f1];
print(f3);

List<int> f4=[4,5,...f1,6,7];
print(f4);

f4.sort();
print(f4);

List<String> f5=["слово", 'очень очень длинное слово', 'очень очень длинное слово очень очень длинное слово', 'сл', 'во'];
f5.sort((a,b)=>a.length.compareTo(b.length));
print(f5);

f5.shuffle();
print(f5);



List<int> f6=[1,2,3,4];

print(f6.map((x)=> x*2));

print(f6.where ((x) => x%2!=0));

print(f6.skip(3));

print (f6.take(3));

print(f6.reduce((a,b)=>a+b));
print(f6.reduce((a,b)=>a*b));




}

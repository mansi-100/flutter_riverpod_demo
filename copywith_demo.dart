void main(){

  //simple provider to give a val just return a val not changeable

  Person p = Person(id: 1, name: 'mansi');
  print(p.name);

  p  = p.copyWith(name: 'k');
  print(p.name);


}

class Person{
  final String name;
  final int id;
  Person({required this.id,required this.name});

  Person copyWith({String? name,int? id}){
    return Person(id: id ?? this.id , name: name ?? this.name); //this means if name coming null then use existing name nd id
  }
/*
in  Flutter,
* copyWith() is commonly used to create a new object by copying an existing object's properties while changing only the values you want.
*/


}
/*copywith demo
* void main(){
  Person p = Person(id: 1, name: 'mansi');
  print(p.name);

  p  = p.copyWith(name: 'k');
  print(p.name);


}

class Person{
  final String name;
  final int id;
  Person({required this.id,required this.name});

  Person copyWith({String? name,int? id}){
      return Person(id: id ?? this.id , name: name ?? this.name); //this means if name coming null then use existing name nd id
  }
/*
in  Flutter,
* copyWith() is commonly used to create a new object by copying an existing object's properties while changing only the values you want.
*/


}
*/

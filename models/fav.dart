//demo 3
class Fav {
  final int id;
  final String name;
  final bool isFav;
  Fav({required this.id,required this.name,required this.isFav});

  Fav copyWith({
    int? id,
    String? name,
    bool? isFav
}){
    return Fav(
        id: id ?? this.id ,
        name: name ?? this.name,
        isFav: isFav ?? this.isFav
    );
  }
}
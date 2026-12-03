import 'package:riverpod_learning/models/fav.dart';

class FavState {
  final String search;
  final List<Fav> allItems;
  final List<Fav> filterItems;

  FavState({required this.search, required this.allItems, required this.filterItems});
  FavState copyWith({String? search,List<Fav>? allItems,List<Fav>? filterItems}){
   return FavState(
       search : search ?? this.search,
       allItems : allItems ?? this.allItems,
       filterItems : filterItems ?? this.filterItems
   );
   }
}
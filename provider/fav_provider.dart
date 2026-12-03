import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_learning/provider/fav_state.dart';

import '../models/fav.dart';

final favProvider = StateNotifierProvider<providerNotifier,FavState>((ref) => providerNotifier(),);

class providerNotifier  extends StateNotifier<FavState>{
  providerNotifier() : super(FavState(search: '', allItems: [], filterItems: []));

  void addItem()
  {
       List<Fav> items =[
         Fav(id: 1, name:'mansi', isFav: true),
         Fav(id: 11, name:'krishna', isFav: false),
         Fav(id: 13, name:'bina', isFav: true),
         Fav(id: 12, name:'ganesha', isFav: true),
       ] ;
       state = state.copyWith(allItems : items.toList(),filterItems: items.toList());
  }
  
  void filterLisst(String search){
    state = state.copyWith(
      filterItems: filterList(allItems: state.allItems, search: search)
    );
  }

  List<Fav> filterList({required List<Fav> allItems,required String search}){
    if(search.isEmpty){
      return allItems;
    }
    return allItems.where((element) => element.name.toLowerCase().contains(search.toLowerCase()),).toList();
  }

  void Lisst({required String option}){
    state = state.copyWith(
        filterItems: favList(allItems: state.allItems, option : option)
    );
  }
  List<Fav> favList({required List<Fav> allItems,required String option}){
    if(option == 'All'){
      return allItems;
    }
    return allItems.where((element) => element.isFav == true,).toList();
  }

}
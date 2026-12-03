/*We do use Riverpod providers. StateNotifierProvider is just one type. HubHire uses NotifierProvider for things like theme mode and AsyncNotifierProvider for things like the auth session. Both come from flutter_riverpod.*/
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_learning/models/cart.dart';
import 'package:riverpod_learning/models/item.dart';
import 'package:riverpod_learning/state_notifier_provider_ui.dart';

//with single state
final searchProvider = StateNotifierProvider<searchh,String>((ref) {
    return searchh();
},);
class searchh extends StateNotifier<String>{
  searchh() : super('');

  void doSearch(String val){
    state = val;
  }
}
//with multiple state example make a class
// class CartNotifier extends StateNotifier<List<Cart>>{
//   CartNotifier() : super([]);
//   void addItem(Cart cart){
//     state = [...state,cart]; //existing + new items
//   }
//
//   List<Cart> getItems(){
//     return state;
//   }
// }
//
// final CartNotifierProvider = StateNotifierProvider<CartNotifier,List<Cart>>((ref) {
//   return CartNotifier();
// },);


//add title in app demo (todo app)
final itemNotifierProvider = StateNotifierProvider<itemNotifier,List<Item>>((ref) {
  return itemNotifier();
},);

class itemNotifier extends StateNotifier<List<Item>>{
  itemNotifier() : super([]);

  void addItem({required String name})
  {
    Item item = Item(id: DateTime.now().millisecond, name: 'new item');
    state.add(item);
    state = state.toList();
  }
  void deleteItem({required int id}){
    state.removeWhere((element) => element.id == id,);
    state = state.toList();
  }

  void updateItem({required int id,required String name}){
    int index = state.indexWhere((element) => element.id == id); //to get index
    state[index].name = name;
    state = state.toList();
  }
}

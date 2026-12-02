/*We do use Riverpod providers. StateNotifierProvider is just one type. HubHire uses NotifierProvider for things like theme mode and AsyncNotifierProvider for things like the auth session. Both come from flutter_riverpod.*/
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';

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
//with multiple state example

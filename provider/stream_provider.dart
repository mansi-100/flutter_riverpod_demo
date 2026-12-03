import 'package:flutter_riverpod/flutter_riverpod.dart';

final streamProv = StreamProvider<int>((ref) async*{
  int counter = 0;
  while(true){
    await Future.delayed(Duration(seconds: 2));
    // throw Exception("errorrrrrr");

    counter+=1;
    yield counter; //send latest value ek ek val return krvanu kaam kre
  }
},);
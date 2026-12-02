import 'package:flutter_riverpod/legacy.dart';

final sliderVal = StateProvider<double>((ref){
  return 0.0;
});

//state provider with multiple state
//define a class for it
class AppState {
  final double sliderVal;
  final String isPassVisible;
  AppState({required this.sliderVal,required this.isPassVisible});

  AppState copyWith({

})
}
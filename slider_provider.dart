import 'package:flutter_riverpod/legacy.dart';
//
// final sliderVal = StateProvider<double>((ref){
//   return 0.0;
// });

final sliderProvider = StateProvider<AppState>((ref) {
  return AppState(sliderVal: 0.5, showPassword:false);
},);
//state provider with multiple state
//define a class for it
class AppState {
  final double sliderVal;
  final bool showPassword;
  AppState({required this.sliderVal,required this.showPassword});

  AppState copyWith({
      double? sliderVal,
    bool? showPassword
}){
    return AppState(sliderVal: sliderVal ?? this.sliderVal,
        showPassword: showPassword ??  this.showPassword
    );
  }
}
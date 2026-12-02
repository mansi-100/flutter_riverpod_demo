import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

//counter app with stateprovider = u can change val inside state provider
final counter = StateProvider<int>((ref) {
  return 0;
},);

final switchProvider = StateProvider<bool>((ref) {
  return false;  
},);

final swtichProvider2 = StateProvider<bool>((ref) {
  return false;
},);
//demo with stateful widget
class StateProviderDemo extends ConsumerStatefulWidget{
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StateProviderDemo();

}

class _StateProviderDemo extends ConsumerState<StateProviderDemo>{

  @override
  Widget build(BuildContext context) {
    print("build");
    return Scaffold(
      body: Center(
          child: Column(
            children: [
              Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
                int val = ref.watch(counter); //and move this declaration from below of print build to here
                print("build2");
                return Text(val.toString() );
              },),
              ElevatedButton(onPressed: () {
                ref.read(counter.notifier).state++;
              }, child: Text("+")),
              ElevatedButton(onPressed: () {
                ref.read(counter.notifier).state--; //to set some val use .state =20
              }, child: Text("-")),
              Consumer(builder: (context, ref, child) {
                print("build3");
                bool switchVal = ref.watch(switchProvider);
                return Switch(value: switchVal, onChanged: (value) {
                  ref.read(switchProvider.notifier).state = value;
                },);
              },)
            ],
          )),
    );
  }

  @override
  void initState() {
    ref.read(switchProvider.notifier).state = true; // with stateful widget u can do this inside init state itself
  }

}

//demo with stateless widget
// class StateProviderDemo extends ConsumerWidget{
//   @override
//   Widget build(BuildContext context,WidgetRef ref) {
//     print("build");
//     return Scaffold(
//         body: Center(
//             child: Column(
//             children: [
//             Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
//               int val = ref.watch(counter); //and move this declaration from below of print build to here
//               print("build2");
//               return Text(val.toString() );
//             },),
//             ElevatedButton(onPressed: () {
//               ref.read(counter.notifier).state++;
//             }, child: Text("+")),
//             ElevatedButton(onPressed: () {
//               ref.read(counter.notifier).state--; //to set some val use .state =20
//             }, child: Text("-")),
//             Consumer(builder: (context, ref, child) {
//               print("build3");
//               bool switchVal = ref.watch(switchProvider);
//               return Switch(value: switchVal, onChanged: (value) {
//                 ref.read(switchProvider.notifier).state = value;
//               },);
//             },)
//           ],
//         )),
//       );
//   }
// //left to see demo with consumer stateful widget
// }
//again issue persist je flutter ma thatu e tthyu bdha widget rebuild thay che every time screen pr when u use stateprovider so better way is
// tme jene rebuild krva mago ene wrap with consumer widget
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/slider_provider.dart';

class StateProviderMultipleStateManage extends ConsumerStatefulWidget {
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StateProviderMultipleStateManageState();

}

class _StateProviderMultipleStateManageState extends ConsumerState<StateProviderMultipleStateManage> {
  @override
  Widget build(BuildContext context) {
    print("build");

    return Scaffold(
      appBar: AppBar(
        title: Text("State provider state manage"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              print("build2");
              final sliderV = ref.watch(sliderVal); //dont forget to move this watch val in consumer to j e work krse

              return  Container(
              height: 200,
              width: 200,
                color: Colors.pink.withValues(alpha: sliderV),
            );
            },
          ),

          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              print("build3");
              final sliderV = ref.watch(sliderVal);
              return Slider(value:  sliderV, onChanged: (value) {
                ref.read(sliderVal.notifier).state = value;
                print(value);
              },
              );
            },
          ),
        ],
      ) ,
    );
  }

}
//instead of use 2 consumer we have 2 solution 1.use common consumer and return container directly in child widget
//2. either make 2
// consumer only be needed jyre koi provider thi val avti hoy ke update thati hoy to e code ne move kro consumer ma jethi whole widget rebuild na thay just etlu j thy change thay to


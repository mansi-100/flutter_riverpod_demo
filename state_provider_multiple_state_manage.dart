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
              final sliderV = ref.watch(sliderProvider.select((value) => value.sliderVal)); //dont forget to move this watch val in consumer to j e work krse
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
              final sliderV = ref.watch(sliderProvider.select((value) => value.sliderVal,)); //if we dont use select here issue is all widgets gets rebuild to prevent we can only get the thing which we want
              return Slider(value:  sliderV, onChanged: (value) {
                final statProvider = ref.read(sliderProvider.notifier);
                statProvider.state = statProvider.state.copyWith(sliderVal: value);
                //or
                // ref.read(sliderProvider.notifier).state = ref.read(sliderProvider.notifier).state.copyWith(sliderVal: value);

                // ref.read(sliderProvider.notifier).state = value; //this was for the single val
                print(value);
              },
              );
            },
          ),
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              final sliderrProvider = ref.watch(sliderProvider.select((value) => value.showPassword,));
              final statProvider = ref.read(sliderProvider.notifier);
              print("bulld4");
              return  Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  obscureText: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    suffixIcon: IconButton(onPressed: () {
                      statProvider.state = statProvider.state.copyWith(showPassword: !sliderrProvider);
                    }, icon: sliderrProvider ? Icon(Icons.remove_red_eye) : Icon(Icons.eighteen_mp_outlined)),
                  ),
                ),
              );
              },
          )
        ],
      ) ,
    );
  }

}
//instead of use 2 consumer we have 2 solution 1.use common consumer and return container directly in child widget
//2. either make 2
// consumer only be needed jyre koi provider thi val avti hoy ke update thati hoy to e code ne move kro consumer ma jethi whole widget rebuild na thay just etlu j thy change thay to


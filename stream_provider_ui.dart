import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/provider/stream_provider.dart';

class StreamProviderUi extends ConsumerWidget {
  const StreamProviderUi({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print("build1");
  return Scaffold(
    appBar: AppBar(title: Text("stream provider demo"),),
    body: Center(child:
    Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
      print("build2");
      final prov = ref.watch(streamProv);
      return prov.when(data: (data) => Text(data.toString())
          , error: (error, stackTrace) => TextButton(onPressed: () {
            //need to invalidate provider for try again option
          ref.invalidate(streamProv);
          print("try again bt");
          },child: Text("not found $error"),), //for try again option use icon btn here
        loading:() =>   CircularProgressIndicator(),);
    },)),
  );
  }
//do error throw
}

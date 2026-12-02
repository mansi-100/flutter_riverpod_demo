import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/state_notifier_example.dart';

class StateNotifierProviderUi extends ConsumerWidget{
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    print("buil1");
    return Scaffold(
    appBar: AppBar(title: Text("Demo of state notifier provider"),),
    body: Column(
    children: [
    TextField(
    onChanged: (value) {
      ref.read(searchProvider.notifier).doSearch(value);
    },
    ),
    Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
      print("buil2");
      final searchProviderCall =ref.watch(searchProvider);

      return  Text(searchProviderCall);

    },
    )]
    ),
    );
  }
}
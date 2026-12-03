import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/provider_basic.dart';
import 'package:riverpod_learning/state_notifier_provider_ui.dart';
import 'package:riverpod_learning/state_provider_demo.dart';
import 'package:riverpod_learning/state_provider_multiple_state_manage.dart';
import 'package:riverpod_learning/stream_provider_ui.dart';

import 'fav_unfav_demo_stateNotifier.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        // home: ProviderBasic()
        // home: StateProviderDemo(),
        // home: StateProviderMultipleStateManage(),
        // home: StateNotifierProviderUi(),
        //   home: FavUnfavDemoStatenotifier()
home: StreamProviderUi(),
      ),

    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
       });
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
         title: Text(widget.title),
      ),
      body: Center(
        child : Text("wc")
      ),
      
    );
  }
}

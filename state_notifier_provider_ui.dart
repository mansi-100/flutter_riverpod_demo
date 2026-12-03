import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/models/cart.dart';
import 'package:riverpod_learning/state_notifier_example.dart';

class StateNotifierProviderUi extends ConsumerWidget{
  @override
  Widget build(BuildContext context,WidgetRef ref) {

    print("build1");

    return Scaffold(
      appBar: AppBar(title: Text("Welcome to demo"),),
      body: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) { 
          print("build2");
          final listData = ref.watch(itemNotifierProvider); // logic is simple read vakhte watch kravanu undhu jethi ene khbr pde ke aa val const read krvani che em
          return ListView.builder(itemCount: listData.length,itemBuilder: (context, index) {
            final listItem = listData[index];  
            return ListTile(
                title:  Text(listItem.name),
              subtitle:  Text(listItem.id.toString()),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: () {
                      ref.read(itemNotifierProvider.notifier).deleteItem(id: listItem.id);
                  }, icon: Icon(Icons.delete)),
                  IconButton(onPressed: () {
                    ref.read(itemNotifierProvider.notifier).updateItem(id: listItem.id, name: 'new upd');
                  }, icon: Icon(Icons.edit))
                ],
              ),
              );
          },);
        },
        ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        ref.read(itemNotifierProvider.notifier).addItem(name: 'new item');
      },child: Icon(Icons.add),) ,
    );

  }
}
/*cart ui pending
final cartProv = ref.watch(CartNotifierProvider);
    print("buil1");
    return Scaffold(
    appBar: AppBar(title: Text("Demo of state notifier provider"),),
    body: Column(
      mainAxisSize: MainAxisSize.min,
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
    ),

      Text("demo of cart "),
      ListTile(
        title: Text("Fruit"),
        subtitle: Text("200\$"),
        trailing: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: () {

            }, icon: Icon(Icons.add)),
            IconButton(onPressed: () {

            }, icon: Icon(Icons.minimize)),

          ],
        ),
      ),
      ListTile(
        title: Text("begs"),
        subtitle: Text("900\$"),
        trailing: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: () {
              // CartNotifierProvider.select((value) => value.firstWhere(item =),)
            }, icon: Icon(Icons.add)),
            IconButton(onPressed: () {

            }, icon: Icon(Icons.minimize)),

          ],
        ),
      ),
    // Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
    //   final prov = ref.read(CartNotifierProvider.notifier).getItems();
    //   prov.map((e) {
    //       return Text(e.quantity.toString());
    //   },);
    // },
    // )
    // Expanded(
      //   child: Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
      //     final cartProvider = ref.watch(CartNotifierProvider);
      //     return ListView.builder(
      //       itemCount: cartProvider.length,
      //       itemBuilder: (context, index) {
      //           return Column(
      //             children: [
      //               Text(cartProvider[index].name),
      //               Text(cartProvider[index].quantity.toString()),
      //             ],
      //           );
      //       }
      //     );
      //   },
      //   ),
      // ),
      ])
 */
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_learning/provider/fav_provider.dart';

class FavUnfavDemoStatenotifier extends ConsumerWidget {
  const FavUnfavDemoStatenotifier({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print("build1");
    return Scaffold(
      appBar: AppBar(
          title: Text("Demo of fav search filters using provider"),
        actions: [
      PopupMenuButton(
        onSelected: (value) {
            ref.read(favProvider.notifier).Lisst(option: value);
      },itemBuilder: (context) {
        return [
          PopupMenuItem(child: Text('All'),value: 'All'),
          PopupMenuItem(child: Text('Filter'),value: 'Filter',),
        ] ;
         },)
        ],
      ),
      body: Column(
        children: [
          TextField(

            decoration: InputDecoration(
              hintText: 'Search',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) {
                ref.read(favProvider.notifier).filterLisst(value);
            },
          ),
          Consumer(builder: (BuildContext context, WidgetRef ref, Widget? child) {
            print("build11");
            final val = ref.watch(favProvider);
            return  Expanded(
              child: ListView.builder(itemCount: val.filterItems.length,itemBuilder: (context, index) {
                final item = val.filterItems[index];
                  return ListTile(
                      title: Text(item.name),
                    trailing: Icon(item.isFav ? Icons.favorite : Icons.favorite_border),
                  );
              },),
            );

          }),
        ],
      ),
        floatingActionButton: FloatingActionButton(onPressed: () {
        ref.read(favProvider.notifier).addItem();
      },child: Icon(Icons.add),),
    );
  }

}

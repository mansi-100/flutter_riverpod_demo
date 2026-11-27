import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//to read a const value = we cant change val of state
final hello = Provider<String>((ref) {
  return "hello";
},);

final age = Provider<int>((ref) {
  return 20;
},);

//provider steps
//1.define provider first
//2.wrap materialapp with provider scope
//3. do extend using consumer widget = by def stateless widget
//4. in buildcontext pass widget ref and call using ref.watch or ref.read

//demo with stateless widget
/*
class ProviderBasic extends ConsumerWidget {
  ProviderBasic({super.key});

//issue with provider was context provide krvo pdto to jene DI kevay e ama nai thay direct widget ref thi thse
//   this is how we can do with provider context.watch<Session>()

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final title = ref.watch(hello);
    final agee = ref.watch(age);
    return Scaffold(
      appBar: AppBar(
        title: Text("Basic Provider demo"),

      ),
      body: Center(child: Column(
        children: [
          Text(title),
          Text(agee.toString())
        ],
      )), //to make provider work we compulsory need to wrap material app with provider scope and use as ref.watch
    );
  }
}
*/

//with stateful widget demo
class ProviderBasic extends ConsumerStatefulWidget {
  ProviderBasic({super.key});

//issue with provider was context provide krvo pdto to jene DI kevay e ama nai thay direct widget ref thi thse
//   this is how we can do with provider context.watch<Session>()


  @override
  ConsumerState<ProviderBasic> createState() => _ProviderBasicState();
}

class _ProviderBasicState extends ConsumerState<ProviderBasic>{
  @override
  Widget build(BuildContext context) {
    final title = ref.watch(hello);
    final agee = ref.watch(age);
    return Scaffold(
        appBar: AppBar(
          title: Text("Basic Provider demo"),

        ),
        body: Center(child: Column(
          children: [
            Text(title),
            Text(agee.toString())
          ],
        )
        )
    );
  }


}
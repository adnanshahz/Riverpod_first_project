import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


final counter = StateProvider<int>((ref) {
  return 0;
});

final SwitchCounter = StateProvider<bool>((ref) {
  return false;
});
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Counter App'),),
        body: Column(
          children: [
            Consumer(
              builder: (context, ref, child ){
                final count = ref.watch(counter);
                print('BUILD 2');
                return  Center(
                  child: Text(
                    count.toString(),
                    style: TextStyle(fontSize: 50),
                  ),
                );
              },
            ),
            Consumer(
              builder: (context, ref, child ){
                final count = ref.watch(SwitchCounter);
                print('BUILD 3');
                return Switch(value: count, onChanged: (value){
                  ref.read(SwitchCounter.notifier).state=value;
                });
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: (){
                  ref.read(counter.notifier).state++;
                }, child: Text('+')),
                ElevatedButton(onPressed: (){
                  ref.read(counter.notifier).state--;
                }, child: Text('-'))
              ],
            )
          ],
        )
    );
  }
}

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//   print('build');
//     return Scaffold(
//       appBar: AppBar(title: const Text('Counter App'),),
//       body: Column(
//         children: [
//           Consumer(
//             builder: (context, ref, child ){
//               final count = ref.watch(counter);
//               print('BUILD 2');
//               return  Center(
//                 child: Text(
//                   count.toString(),
//                   style: TextStyle(fontSize: 50),
//                 ),
//               );
//             },
//           ),
//           Consumer(
//             builder: (context, ref, child ){
//               final count = ref.watch(SwitchCounter);
//               print('BUILD 3');
//               return Switch(value: count, onChanged: (value){
//                 ref.read(SwitchCounter.notifier).state=value;
//               });
//             },
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ElevatedButton(onPressed: (){
//                 ref.read(counter.notifier).state++;
//               }, child: Text('+')),
//               ElevatedButton(onPressed: (){
//                 ref.read(counter.notifier).state--;
//               }, child: Text('-'))
//             ],
//           )
//         ],
//       )
//     );;
//   }
// }






















//simple provider
// final hello = Provider<String>((ref) {
//   return 'Subscribed';
// });
// state provider
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final Hello1 = ref.watch(hello);
//     final Hello2 = ref.watch(age);
//     return Scaffold(
//     appBar: AppBar(),
//     body: Center(
//     child: Text(Hello1 +" "+ Hello2.toString() ,style: TextStyle(fontSize: 50), ),
//
//     ),
//     );
//   }
// }

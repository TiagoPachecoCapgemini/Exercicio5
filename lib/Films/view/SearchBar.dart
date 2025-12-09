// import 'package:exercicio5/Films/controller/SearchProvider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class SearchBar extends ConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return TextField(
//       decoration: InputDecoration(
//         hintText: "Pesquisar por Filme...",
//         prefixIcon: Icon(Icons.search),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         filled: true,
//         fillColor: Colors.white,
//       ),
//       onChanged: (value) {
//         ref.read(searchQueryProvider.notifier).state = value;
//       },
//     );
//   }
// }
import 'package:exercicio5/Films/view/HomePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
            useMaterial3: false,
          ),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
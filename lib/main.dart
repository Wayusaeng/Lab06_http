import 'package:flutter/material.dart';
import 'ex1_get.dart';
import 'ex2_post.dart';
import 'ex3_put.dart';
import 'ex4_delete.dart';
import 'ex5_search.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HTTP Methods',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const GetExamplePage(),
      // home: const PostExamplePage(),
      // home: const PutExamplePage(),
      // home: const DeleteExamplePage(),
      // home: const SearchExamplePage(),
    );
  }
}
import 'package:flutter/material.dart';
import 'home.dart';
import 'results.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => Home(),
        "/results": (context) => Results(),
      },
    );
  }
}
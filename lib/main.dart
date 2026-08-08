import 'package:flutter/material.dart';
import 'package:merchant_calculator/screen/homescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Theme.of(context),
      themeMode: ThemeMode.dark,
      home: Homescreen(),
    );
  }
}

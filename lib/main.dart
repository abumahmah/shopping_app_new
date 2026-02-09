import 'package:flutter/material.dart';
import 'package:shopping_app_new/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping App',
      theme: ThemeData(
        fontFamily: "Montserrat",
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 54, 167, 59),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          prefixIconColor: Colors.grey,
        ),
      ),

      home: const HomePage(),
    );
  }
}

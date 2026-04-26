import 'package:flutter/material.dart';
import 'package:book_app/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book App',
      theme: ThemeData(
        useMaterial3: true,
        //scaffoldBackgroundColor: const Color.fromARGB(255, 59, 177, 255),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.yellow, 
          primary: Colors.yellow,
          ),
          appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 201, 249, 255),
          foregroundColor: Color.fromARGB(255, 58, 57, 57),
          ),
      ),
      home: const HomePage(),
    );
  }
}
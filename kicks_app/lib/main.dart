import 'package:flutter/material.dart';
import 'views/product_list_screen.dart';

void main() {
  runApp(const KicksApp());
}

class KicksApp extends StatelessWidget {
  const KicksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kicks Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        primaryColor: Colors.tealAccent,
        useMaterial3: true,
      ),
      home: const ProductListScreen(),
    );
  }
}
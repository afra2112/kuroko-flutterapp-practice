import 'package:flutter/material.dart';
import 'package:proyecto2_one_piece/pages/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "One Piece",
      home: Home(),
    );
  }
}
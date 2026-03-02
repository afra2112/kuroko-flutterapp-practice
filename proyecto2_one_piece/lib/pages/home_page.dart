import 'package:flutter/material.dart';
import 'package:proyecto2_one_piece/widgets/contenido.dart';
import 'package:proyecto2_one_piece/widgets/header.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 19, 19, 19),
      body: Column(
        children: [
          Header(),
          Contenido()
        ],
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Color.fromARGB(255, 95, 25, 208),onPressed: (){}, child: Icon(Icons.add, color: Colors.white,),),
    );
  }
}
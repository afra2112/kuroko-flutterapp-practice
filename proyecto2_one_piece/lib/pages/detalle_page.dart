import 'package:flutter/material.dart';
import 'package:proyecto2_one_piece/widgets/blur_container.dart';
import 'package:proyecto2_one_piece/widgets/info_title.dart';

class Detallepage extends StatelessWidget {
  const Detallepage({
    super.key,
    required this.color,
    required this.imagen,
    required this.nombre,
  });

  final int color;
  final String imagen;
  final String nombre;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(color), Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.fromLTRB(12, 40, 0, 0),
                  child: SizedBox(height: 500.0, child: Image.asset(imagen)),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: BlurContainer(
                    child: Container(
                      width: 160.0,
                      height: 50.0,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                      child: Text(
                        nombre,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
              child: Text(
                "$nombre #Personaje",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
              child: Text("Kurono no basket", style: TextStyle(color: Colors.white70)),
            ),
            SizedBox(height: 50),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InfoTitle(subtitulo: "Creador", titulo: "Tadatoshi Fujimaki"),
                  InfoTitle(subtitulo: "Japon", titulo: "Pais")
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

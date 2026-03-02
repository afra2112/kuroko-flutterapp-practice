import 'package:flutter/material.dart';

class InfoTitle extends StatelessWidget {
  const InfoTitle({super.key, required this.subtitulo, required this.titulo});

  final String titulo;
  final String subtitulo;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Text(subtitulo, style: TextStyle(
          color: Colors.white70,
          
        ),)
      ],
    );
  }
}

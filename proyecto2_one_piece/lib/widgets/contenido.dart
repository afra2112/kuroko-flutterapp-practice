import 'package:flutter/material.dart';
import 'package:proyecto2_one_piece/pages/detalle_page.dart';

class Contenido extends StatefulWidget {
  const Contenido({super.key});

  @override
  State<Contenido> createState() => _ContenidoState();
}

class _ContenidoState extends State<Contenido> {
  double anchoPantalla = 0;
  @override
  Widget build(BuildContext context) {
    anchoPantalla = MediaQuery.of(context).size.width - 40;
    return Expanded(
      child: ListView(
        padding: EdgeInsets.all(20),
        children: <Widget>[
          Text(
            'Portadas',
            style: TextStyle(
              color: Colors.white,
              decoration: TextDecoration.none,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              imagenPortada(),
              imagenPortada(),
              imagenPortada(),
            ],
          ),
          SizedBox(height: 40),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Personajes",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    "filtrar",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  personajesContainer(0xFF2196F3,"01","Kuroko"),
                  personajesContainer(0xDDE21507,"02","Kagami"),
                  personajesContainer(0xFF1E3097,"03","Aomine"),
                  personajesContainer(0xFF1AA31F,"04","Midorima"),
                  personajesContainer(0xFFE91E63,"05","Akashi"),
                  personajesContainer(0xFFFFEB3B,"06","Kise"),
                  personajesContainer(0xFF673AB7,"07","Murasakibara"),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget imagenPortada() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(15),
          child: Image.asset("assets/rr.jpeg", width: anchoPantalla * 0.3),
        ),
        SizedBox(height: 15),
        RichText(
          text: TextSpan(
            text: "Imagen1 ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              decoration: TextDecoration.none,
              fontWeight: FontWeight.bold,
            ),
            children: <TextSpan>[
              TextSpan(
                text: '(2018)',
                style: TextStyle(
                  color: Colors.white,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget personajesContainer(int color, String imagen, String nombre) {
    return GestureDetector(
      onTap: (){
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Detallepage(color:color, imagen: "assets/$imagen.png", nombre: nombre,)));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        margin: EdgeInsets.only(bottom: 30),
        height: 90,
        decoration: BoxDecoration(
          color: Color.fromARGB(66, 43, 43, 43),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(color),
                        blurRadius: 8,
                        spreadRadius: 3,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.asset("assets/$imagen.png", height: 80, width: 40,fit: BoxFit.cover,),
                ),
                SizedBox(width: 20),
                Text(
                  nombre,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),
      ),
    );
  }
}

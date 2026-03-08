import 'package:flutter/material.dart';
//import 'views/city/city.dart';
import 'views/home/home.dart'; //pour afficher la page home
// enlever le commentaire et mettre en commentaire import city

void main() => runApp(const DrSathusteinTrip());

class DrSathusteinTrip extends StatelessWidget {
  const DrSathusteinTrip({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      //home: City()
      home: Home(),
    );
    // pour afficher la page d'accueil
  }
}

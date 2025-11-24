import 'package:flutter/material.dart';
class Film {
  final String name;
  final double price;
  final String imagePath;
  Film({
    required this.name,
    required this.price,
    required this.imagePath,
  });
}
List<Film> films = [
  Film(name: "Spongbob", price: 15, imagePath: 'assets/spongbob1.png'),
  Film(name: "Spider-Man", price: 12, imagePath: 'assets/spiderman1.png'),
  Film(name: "Superman", price: 10, imagePath: 'assets/superman1.png'),
];

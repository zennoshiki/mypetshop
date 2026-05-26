import 'package:flutter/material.dart';

class Category {
  final String name, image;
  final Color fbackgroundcolor1;

  Category({
    required this.name,
    required this.image,
    required this.fbackgroundcolor1,
  });
}

List<Category> category = [
  Category(
    name: "Pedigree",
    image: "assets/images/pedigree.png",
    fbackgroundcolor1: Colors.blue,
  ),
  Category(
    name: "Whiska",
    image: "assets/images/whiska.jpg",
    fbackgroundcolor1: const Color.fromARGB(255, 191, 235, 16),
  ),
  Category(
    name: "Friskies",
    image: "assets/images/friskies.jpg",
    fbackgroundcolor1: const Color.fromARGB(255, 243, 33, 33),
  ),
  Category(
    name: "Purina",
    image: "assets/images/purina.jpg",
    fbackgroundcolor1: const Color.fromARGB(255, 215, 22, 202),
  ),
  Category(
    name: "Me-O",
    image: "assets/images/me-o.jpg",
    fbackgroundcolor1: const Color.fromARGB(255, 18, 216, 27),
  ),
];

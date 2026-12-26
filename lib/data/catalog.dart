import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.finish,
    required this.price,
    required this.summary,
    required this.highlights,
    required this.icon,
    required this.tone,
  });

  final String id;
  final String name;
  final String category;
  final String finish;
  final int price;
  final String summary;
  final List<String> highlights;
  final IconData icon;
  final Color tone;
}

const finishes = ['Chrome', 'Matte Black', 'Brushed Gold', 'White'];

const catalog = <Product>[
  Product(
    id: 'basin-mixer',
    name: 'Arc Single Lever Basin Mixer',
    category: 'Mixers',
    finish: 'Chrome',
    price: 2450,
    summary: 'A low, quiet mixer for counter basins. Soft lever and a steady aerated stream.',
    highlights: ['Single lever', 'Ceramic cartridge', 'Deck mounted'],
    icon: Icons.water_drop_outlined,
    tone: Color(0xFF8EA8B0),
  ),
  Product(
    id: 'rain-shower',
    name: 'Square Rainfall Shower',
    category: 'Showers',
    finish: 'Matte Black',
    price: 6800,
    summary: 'A wide overhead shower for a full, even fall. Made for open bathrooms.',
    highlights: ['200 mm face', 'Rubber nozzles', 'Wall arm included'],
    icon: Icons.shower,
    tone: Color(0xFF2C3338),
  ),
  Product(
    id: 'wall-basin',
    name: 'Wall Hung Basin 600',
    category: 'Basins',
    finish: 'White',
    price: 8900,
    summary: 'A slim ceramic basin that keeps the floor clear and the room brighter.',
    highlights: ['600 mm', 'Gloss ceramic', 'Overflow ready'],
    icon: Icons.countertops,
    tone: Color(0xFFD7D2C8),
  ),
  Product(
    id: 'rimless-closet',
    name: 'Rimless Wall Hung Closet',
    category: 'Closets',
    finish: 'White',
    price: 12400,
    summary: 'A rimless closet with a quiet close seat. Easier to clean, calmer in use.',
    highlights: ['Rimless bowl', 'Soft-close seat', 'Concealed cistern ready'],
    icon: Icons.bathroom_outlined,
    tone: Color(0xFFE7E2D8),
  ),
  Product(
    id: 'oval-tub',
    name: 'Freestanding Oval Bathtub',
    category: 'Bathtubs',
    finish: 'Gloss White',
    price: 28500,
    summary: 'A deep oval tub for a quiet soak. Sits on its own in the centre of the room.',
    highlights: ['Freestanding', 'Gloss acrylic', 'Centre waste'],
    icon: Icons.hot_tub_outlined,
    tone: Color(0xFFC9D5D8),
  ),
  Product(
    id: 'diverter',
    name: 'Concealed Diverter',
    category: 'Showers',
    finish: 'Chrome',
    price: 3150,
    summary: 'Moves water between the overhead, hand shower, and spout from one plate.',
    highlights: ['3-way', 'Concealed body', 'Slim plate'],
    icon: Icons.tune,
    tone: Color(0xFFB7C4C8),
  ),
  Product(
    id: 'health-faucet',
    name: 'Health Faucet',
    category: 'Accessories',
    finish: 'Chrome',
    price: 890,
    summary: 'A compact hand spray with a smooth trigger and a flexible hose.',
    highlights: ['ABS body', '1.2 m hose', 'Wall hook'],
    icon: Icons.sanitizer_outlined,
    tone: Color(0xFF9BB0A8),
  ),
  Product(
    id: 'kitchen-mixer',
    name: 'Swivel Kitchen Mixer',
    category: 'Mixers',
    finish: 'Brushed Gold',
    price: 4200,
    summary: 'A high spout that swings across a double bowl sink.',
    highlights: ['Swivel spout', 'Hot and cold', 'Deck mounted'],
    icon: Icons.kitchen,
    tone: Color(0xFFC6A15B),
  ),
  Product(
    id: 'round-shower',
    name: 'Round Overhead Shower',
    category: 'Showers',
    finish: 'Chrome',
    price: 1650,
    summary: 'A classic round face for a daily shower. Light, bright, and easy to match.',
    highlights: ['150 mm', 'Chrome plated', 'Anti-clog nozzles'],
    icon: Icons.water,
    tone: Color(0xFF7F98A3),
  ),
  Product(
    id: 'counter-basin',
    name: 'Counter Top Vessel Basin',
    category: 'Basins',
    finish: 'Matte Sand',
    price: 7400,
    summary: 'A sitting vessel basin with a soft matte surface for vanities.',
    highlights: ['Above counter', 'Matte glaze', 'No tap hole'],
    icon: Icons.circle_outlined,
    tone: Color(0xFFD2C2A8),
  ),
];

const categories = [
  'All',
  'Mixers',
  'Showers',
  'Basins',
  'Closets',
  'Bathtubs',
  'Accessories',
];

String formatInr(int amount) {
  final digits = amount.toString();
  if (digits.length <= 3) {
    return '₹$digits';
  }
  final last = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) {
    parts.insert(0, rest);
  }
  parts.add(last);
  return '₹${parts.join(',')}';
}

List<Product> productsFor(String category, String query) {
  final needle = query.trim().toLowerCase();
  return catalog.where((product) {
    final inCategory = category == 'All' || product.category == category;
    final inQuery = needle.isEmpty ||
        product.name.toLowerCase().contains(needle) ||
        product.finish.toLowerCase().contains(needle) ||
        product.category.toLowerCase().contains(needle);
    return inCategory && inQuery;
  }).toList();
}

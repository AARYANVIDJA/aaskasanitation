import 'package:flutter/material.dart';

class FittingCategory {
  const FittingCategory({
    required this.name,
    required this.icon,
    required this.line,
  });

  final String name;
  final IconData icon;
  final String line;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.summary,
    required this.icon,
    required this.finishes,
    required this.specs,
    this.imageAsset,
  });

  final String id;
  final String name;
  final String category;
  final int price;
  final String summary;
  final IconData icon;
  final List<String> finishes;
  final List<String> specs;
  final String? imageAsset;
}

const categories = <FittingCategory>[
  FittingCategory(
    name: 'Faucets',
    icon: Icons.water_drop_outlined,
    line: 'Basin and sink mixers',
  ),
  FittingCategory(
    name: 'Showers',
    icon: Icons.shower_outlined,
    line: 'Rain and hand showers',
  ),
  FittingCategory(
    name: 'Basins',
    icon: Icons.countertops_outlined,
    line: 'Counter and wall basins',
  ),
  FittingCategory(
    name: 'Closets',
    icon: Icons.bathroom_outlined,
    line: 'Floor and wall hung',
  ),
  FittingCategory(
    name: 'Accessories',
    icon: Icons.dry_outlined,
    line: 'Rails, rings, and shelves',
  ),
  FittingCategory(
    name: 'Concealed',
    icon: Icons.tune_outlined,
    line: 'Diverters and bodies',
  ),
];

const products = <Product>[
  Product(
    id: 'arc-basin',
    name: 'Arc Basin Mixer',
    category: 'Faucets',
    price: 4850,
    summary: 'A low, curved spout for counter basins. Smooth single-lever control.',
    icon: Icons.water_drop_outlined,
    finishes: ['Chrome', 'Matte black', 'Brushed gold'],
    specs: ['Single lever', 'Ceramic cartridge', 'Deck mounted'],
    imageAsset: 'assets/images/faucet.jpg',
  ),
  Product(
    id: 'wall-mixer',
    name: 'Wall Mixer',
    category: 'Faucets',
    price: 6200,
    summary: 'A compact wall mixer for wash areas and utility sinks.',
    icon: Icons.water_drop_outlined,
    finishes: ['Chrome', 'Matte black'],
    specs: ['Wall mounted', 'Quarter turn', 'Long spout'],
    imageAsset: 'assets/images/faucet.jpg',
  ),
  Product(
    id: 'sink-cock',
    name: 'Swan Neck Sink Cock',
    category: 'Faucets',
    price: 2140,
    summary: 'A tall neck for kitchen and utility sinks, easy to clean.',
    icon: Icons.water_drop_outlined,
    finishes: ['Chrome', 'White'],
    specs: ['Swan neck', 'Foam flow', 'Table mounted'],
    imageAsset: 'assets/images/faucet.jpg',
  ),
  Product(
    id: 'rain-10',
    name: 'Rain Cascade 10"',
    category: 'Showers',
    price: 8900,
    summary: 'A wide overhead shower with an even, quiet spray.',
    icon: Icons.shower_outlined,
    finishes: ['Chrome', 'Matte black', 'Brushed gold'],
    specs: ['250 mm face', 'Anti-clog nozzles', 'Ceiling or arm'],
  ),
  Product(
    id: 'hand-shower',
    name: 'Hand Shower Set',
    category: 'Showers',
    price: 2450,
    summary: 'Three spray modes with a rail and 1.5 m hose.',
    icon: Icons.shower_outlined,
    finishes: ['Chrome', 'Matte black'],
    specs: ['3 functions', 'Adjustable rail', '1.5 m hose'],
  ),
  Product(
    id: 'oval-basin',
    name: 'Oval Counter Basin',
    category: 'Basins',
    price: 7600,
    summary: 'A glazed oval basin that sits on the counter.',
    icon: Icons.countertops_outlined,
    finishes: ['White', 'Ivory'],
    specs: ['Ceramic', 'Counter top', 'Overflow ready'],
  ),
  Product(
    id: 'wall-basin',
    name: 'Wall Hung Basin',
    category: 'Basins',
    price: 5400,
    summary: 'A slim wall basin that keeps the floor clear.',
    icon: Icons.countertops_outlined,
    finishes: ['White'],
    specs: ['Wall hung', 'Single tap hole', 'Concealed bracket'],
  ),
  Product(
    id: 'wall-closet',
    name: 'Wall Hung Closet',
    category: 'Closets',
    price: 12400,
    summary: 'A rimless wall hung closet with a soft-close seat.',
    icon: Icons.bathroom_outlined,
    finishes: ['White'],
    specs: ['Rimless bowl', 'Soft-close seat', 'Concealed cistern'],
  ),
  Product(
    id: 'floor-closet',
    name: 'Floor Mount Closet',
    category: 'Closets',
    price: 9800,
    summary: 'A one-piece floor closet with a quiet flush.',
    icon: Icons.bathroom_outlined,
    finishes: ['White', 'Ivory'],
    specs: ['One piece', 'Dual flush', 'Soft-close seat'],
  ),
  Product(
    id: 'towel-rail',
    name: 'Brass Towel Rail',
    category: 'Accessories',
    price: 1890,
    summary: 'A 24 inch rail with concealed fixings.',
    icon: Icons.dry_outlined,
    finishes: ['Chrome', 'Brushed gold', 'Matte black'],
    specs: ['600 mm', 'Concealed screws', 'Solid bar'],
  ),
  Product(
    id: 'robe-hook',
    name: 'Twin Robe Hook',
    category: 'Accessories',
    price: 640,
    summary: 'A small double hook for robes and towels.',
    icon: Icons.dry_outlined,
    finishes: ['Chrome', 'Matte black', 'Brushed gold'],
    specs: ['Twin hook', 'Wall mounted', 'Matching range'],
  ),
  Product(
    id: 'diverter',
    name: 'Concealed Diverter',
    category: 'Concealed',
    price: 5350,
    summary: 'A three-way diverter body for shower and spout.',
    icon: Icons.tune_outlined,
    finishes: ['Chrome', 'Matte black'],
    specs: ['3 outlets', 'Concealed body', 'Ceramic disc'],
  ),
];

String formatInr(int amount) {
  final digits = amount.toString();
  if (digits.length <= 3) return '₹$digits';
  final last3 = digits.substring(digits.length - 3);
  var rest = digits.substring(0, digits.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) parts.insert(0, rest);
  return '₹${parts.join(',')},$last3';
}

Product? productById(String id) {
  for (final product in products) {
    if (product.id == id) return product;
  }
  return null;
}

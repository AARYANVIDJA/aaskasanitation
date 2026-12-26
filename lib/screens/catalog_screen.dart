import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => CatalogScreenState();
}

class CatalogScreenState extends State<CatalogScreen> {
  static const _finishes = ['All finishes', 'Chrome', 'Matte black', 'Brushed gold', 'White'];

  final _search = TextEditingController();
  String _category = 'All';
  String _finish = 'All finishes';

  void selectCategory(String category) {
    setState(() => _category = category);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Product> _filteredProducts() {
    final query = _search.text.trim().toLowerCase();
    return products.where((product) {
      final matchesCategory = _category == 'All' || product.category == _category;
      if (!matchesCategory) return false;
      final matchesFinish = _finish == 'All finishes' || product.finishes.contains(_finish);
      if (!matchesFinish) return false;
      if (query.isEmpty) return true;
      return product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query) ||
          product.summary.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts();
    final filterLabels = ['All', for (final category in categories) category.name];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Products',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _search,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Search mixers, showers, basins',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: filterLabels.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = filterLabels[index];
              final selected = category == _category;
              return ChoiceChip(
                label: Text(category),
                selected: selected,
                selectedColor: AppColors.deep,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => selectCategory(category),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _finishes.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final finish = _finishes[index];
              final selected = finish == _finish;
              return FilterChip(
                label: Text(finish),
                selected: selected,
                showCheckmark: false,
                selectedColor: AppColors.ink,
                backgroundColor: AppColors.paper,
                side: BorderSide(color: selected ? AppColors.ink : AppColors.line),
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AppColors.stone,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _finish = finish),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('No fittings match that search.'))
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final product = filtered[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ProductDetailScreen(product: product),
                          ),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

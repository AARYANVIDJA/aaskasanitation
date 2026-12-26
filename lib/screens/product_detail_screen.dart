import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/enquiry_model.dart';
import '../theme/app_colors.dart';
import '../widgets/product_card.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String _finish = widget.product.finishes.first;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final enquiry = EnquiryScope.of(context);
    final added = enquiry.contains(product.id, _finish);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(product.category)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductVisual(
                    icon: product.icon,
                    finish: _finish,
                    imageAsset: product.imageAsset,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatInr(product.price),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deep,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.summary,
                    style: const TextStyle(color: AppColors.stone, height: 1.45, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  const Text('Finish', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final finish in product.finishes)
                        ChoiceChip(
                          label: Text(finish),
                          selected: _finish == finish,
                          selectedColor: AppColors.ink,
                          labelStyle: TextStyle(
                            color: _finish == finish ? Colors.white : AppColors.ink,
                            fontWeight: FontWeight.w600,
                          ),
                          backgroundColor: AppColors.paper,
                          side: const BorderSide(color: AppColors.line),
                          onSelected: (_) => setState(() => _finish = finish),
                        ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text('Details', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  for (final spec in product.specs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          const Icon(Icons.check, size: 18, color: AppColors.deep),
                          const SizedBox(width: 8),
                          Text(spec),
                        ],
                      ),
                    ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: added
                          ? null
                          : () {
                              enquiry.add(product, _finish);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${product.name} added to your enquiry'),
                                ),
                              );
                            },
                      icon: Icon(added ? Icons.check : Icons.playlist_add),
                      label: Text(added ? 'Added to enquiry' : 'Add to enquiry'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/enquiry_model.dart';
import '../theme/app_colors.dart';
import '../widgets/brand_mark.dart';
import '../widgets/product_card.dart';
import 'about_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onBrowse,
    required this.onOpenCategory,
  });

  final VoidCallback onBrowse;
  final ValueChanged<String> onOpenCategory;

  @override
  Widget build(BuildContext context) {
    final featured = products.take(4).toList();
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
            child: Row(
              children: [
                const BrandLockup(),
                const Spacer(),
                IconButton(
                  tooltip: 'About',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
                    );
                  },
                  icon: const Icon(Icons.info_outline),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.ink,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BATH FITTINGS',
                    style: TextStyle(
                      color: AppColors.brass,
                      letterSpacing: 1.6,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Fittings that make a bathroom feel finished.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Mixers, showers, basins, closets, and the pieces around them.',
                    style: TextStyle(color: Colors.white70, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.brass,
                      foregroundColor: AppColors.ink,
                    ),
                    onPressed: onBrowse,
                    child: const Text('Browse the range'),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 92,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              children: [
                for (final category in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _CategoryTile(
                      label: category.name,
                      onTap: () => onOpenCategory(category.name),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, 12),
            child: Text(
              'Featured fittings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final product = featured[index];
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
              childCount: featured.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, 12),
            child: Text(
              'Curated bathroom sets',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 204,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: const [
                _BathroomSetCard(
                  title: 'Guest Powder Room',
                  subtitle: 'Basin, mixer & towel rail',
                  finish: 'Chrome',
                  productIds: ['wall-basin', 'arc-basin', 'towel-rail'],
                ),
                SizedBox(width: 12),
                _BathroomSetCard(
                  title: 'Master Rain Bath',
                  subtitle: 'Rain shower, diverter & closet',
                  finish: 'Matte black',
                  productIds: ['rain-10', 'diverter', 'wall-closet'],
                ),
                SizedBox(width: 12),
                _BathroomSetCard(
                  title: 'Brushed Gold Suite',
                  subtitle: 'Arc mixer, rain shower & hook',
                  finish: 'Brushed gold',
                  productIds: ['arc-basin', 'rain-10', 'robe-hook'],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _BathroomSetCard extends StatelessWidget {
  const _BathroomSetCard({
    required this.title,
    required this.subtitle,
    required this.finish,
    required this.productIds,
  });

  final String title;
  final String subtitle;
  final String finish;
  final List<String> productIds;

  @override
  Widget build(BuildContext context) {
    final entries = <EnquiryItem>[];
    var total = 0;
    for (final id in productIds) {
      final product = productById(id);
      if (product != null) {
        final chosenFinish = product.finishes.contains(finish) ? finish : product.finishes.first;
        entries.add(EnquiryItem(product: product, finish: chosenFinish));
        total += product.price;
      }
    }

    return Container(
      width: 256,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${entries.length} FITTINGS · ${finish.toUpperCase()}',
            style: const TextStyle(
              color: AppColors.deep,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: AppColors.stone, fontSize: 12)),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  formatInr(total),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  EnquiryScope.of(context).addAll(entries);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text('Added $title to enquiry')),
                    );
                },
                child: const Text('Add set'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.paper,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          width: 108,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.line),
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}

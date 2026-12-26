import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_colors.dart';

class ProductVisual extends StatelessWidget {
  const ProductVisual({
    super.key,
    required this.icon,
    required this.finish,
    this.imageAsset,
    this.compact = false,
  });

  final IconData icon;
  final String finish;
  final String? imageAsset;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact ? 112 : 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(compact ? 18 : 28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deep, AppColors.ink],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(compact ? 18 : 28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageAsset != null)
              Image.asset(
                imageAsset!,
                fit: BoxFit.cover,
              )
            else ...[
              Positioned(
                right: -20,
                top: -24,
                child: Container(
                  width: compact ? 90 : 140,
                  height: compact ? 90 : 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.brass.withValues(alpha: 0.22),
                  ),
                ),
              ),
              Center(
                child: Icon(
                  icon,
                  size: compact ? 40 : 72,
                  color: AppColors.brassSoft,
                ),
              ),
            ],
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  finish,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.paper,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductVisual(
                icon: product.icon,
                finish: product.finishes.first,
                imageAsset: product.imageAsset,
                compact: true,
              ),
              const SizedBox(height: 12),
              Text(
                product.category.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.deep,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                product.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  height: 1.2,
                ),
              ),
              const Spacer(),
              Text(
                formatInr(product.price),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

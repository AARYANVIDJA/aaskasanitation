import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44, this.light = false});

  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      padding: light
          ? EdgeInsets.symmetric(horizontal: size * 0.22, vertical: size * 0.14)
          : EdgeInsets.zero,
      decoration: light
          ? BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(size * 0.26),
            )
          : null,
      child: Image.asset(
        'assets/images/akvid_logo.png',
        fit: BoxFit.contain,
      ),
    );
  }
}

class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.light = false});

  final bool light;

  @override
  Widget build(BuildContext context) {
    final title = light ? Colors.white : AppColors.ink;
    final subtitle = light ? AppColors.brassSoft : AppColors.stone;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandMark(light: light),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'AASKA',
              style: TextStyle(
                color: title,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.6,
                fontSize: 16,
              ),
            ),
            Text(
              'SANITATION',
              style: TextStyle(
                color: subtitle,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.4,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

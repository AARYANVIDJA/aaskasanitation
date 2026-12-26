import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/brand_mark.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BrandLockup(),
                  SizedBox(height: 22),
                  Text(
                    'Bath fittings, supplied with care.',
                    style: TextStyle(fontSize: 30, height: 1.15, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'AASKA SANITATION helps homeowners, contractors, and builders choose sanitary fittings that belong in a finished bathroom. This first version is the showroom: the range, the services, and a way to start an enquiry.',
                    style: TextStyle(color: AppColors.stone, height: 1.45, fontSize: 16),
                  ),
                  SizedBox(height: 18),
                  _AboutPoint(title: 'Range', body: 'Faucets, showers, basins, closets, accessories, and concealed bodies.'),
                  _AboutPoint(title: 'Finishes', body: 'Chrome, matte black, brushed gold, and glazed white ware.'),
                  _AboutPoint(title: 'Next', body: 'Your real prices, photos, phone number, and showroom address can replace this sample list.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutPoint extends StatelessWidget {
  const _AboutPoint({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(body, style: const TextStyle(color: AppColors.stone, height: 1.35)),
          ],
        ),
      ),
    );
  }
}

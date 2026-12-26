import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const services = [
      (
        Icons.home_repair_service_outlined,
        'Bathroom fitting',
        'We install mixers, showers, basins, and closets in new and existing bathrooms.',
      ),
      (
        Icons.autorenew,
        'Replacement',
        'Swap worn taps, seats, and showers without reworking the whole room.',
      ),
      (
        Icons.apartment_outlined,
        'Builder supply',
        'Repeat fittings and quantities for apartments, hotels, and site work.',
      ),
      (
        Icons.support_agent_outlined,
        'After care',
        'Help with cartridges, seats, and finish matching after the job.',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Text(
          'Services',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        const Text(
          'Supply and fitting for homes and projects.',
          style: TextStyle(color: AppColors.stone, fontSize: 16),
        ),
        const SizedBox(height: 18),
        for (final service in services) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(service.$1, color: AppColors.deep),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(service.$2, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(service.$3, style: const TextStyle(color: AppColors.stone, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

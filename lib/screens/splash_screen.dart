import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/brand_mark.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();

  late final Animation<double> _progress = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openShowroom() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ink,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedBuilder(
                animation: _progress,
                builder: (context, _) {
                  final value = _progress.value;
                  final ready = value >= 0.99;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.scale(
                        scale: 0.94 + (0.06 * value),
                        alignment: Alignment.centerLeft,
                        child: const BrandMark(size: 60, light: true),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 160,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: value,
                            minHeight: 3,
                            backgroundColor: Colors.white12,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.brass,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ready ? 'AASKA SANITATION' : 'LOADING SHOWROOM…',
                        style: const TextStyle(
                          color: AppColors.brassSoft,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2.0,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const Spacer(),
              Container(width: 48, height: 2, color: AppColors.brass),
              const SizedBox(height: 18),
              const Text(
                'Sanitary ware\nand bath fittings.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  height: 1.05,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'A showroom app for AASKA SANITATION. Browse the range, then ask for a quote.',
                style: TextStyle(color: Colors.white70, height: 1.45, fontSize: 16),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.brass,
                    foregroundColor: AppColors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _openShowroom,
                  child: const Text('Enter showroom'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

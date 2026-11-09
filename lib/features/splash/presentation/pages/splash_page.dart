import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/constants/app_assets.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/router/app_router.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/app_background.dart';
import 'package:grainly/core/widgets/asset_image_box.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2400), () {
      if (mounted) context.go(AppRoutes.home);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return Scaffold(
      body: AppBackground(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, t, child) {
              return Opacity(
                opacity: t,
                child: Transform.scale(scale: 0.9 + 0.1 * t, child: child),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 128,
                  height: 128,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppGradients.accent(scheme),
                    boxShadow: [
                      BoxShadow(
                        color: scheme.primary.faded(0.5),
                        blurRadius: 40,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: const ClipOval(
                    child: AssetImageBox(
                      asset: AppAssets.logo,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                context.sp.xl.h,
                Text(
                  context.s.appName,
                  style: text.headlineLarge?.copyWith(
                    letterSpacing: context.tracking(1),
                  ),
                ),
                context.sp.sm.h,
                Text(
                  context.s.tagline,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:grainly/core/l10n/l10n_extensions.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/features/history/domain/entities/cook_entry.dart';

class CookingDoneDialog extends StatelessWidget {
  const CookingDoneDialog({
    super.key,
    required this.entry,
    required this.keepWarm,
  });

  final CookEntry entry;
  final bool keepWarm;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(context.sp.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 700),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradients.accent(scheme),
                  boxShadow: [
                    BoxShadow(
                      color: scheme.primary.faded(0.45),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 44,
                  color: scheme.onSurface,
                ),
              ),
            ),
            context.sp.lg.h,
            Text(
              context.s.riceReady,
              textAlign: TextAlign.center,
              style: text.titleLarge,
            ),
            context.sp.sm.h,
            Text(
              context.s.finishedAfter(
                context.s.programName(entry.type),
                entry.minutes,
              ),
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            if (keepWarm) ...[
              context.sp.xs.h,
              Text(
                context.s.keepWarmOn,
                textAlign: TextAlign.center,
                style: text.bodySmall?.copyWith(color: scheme.secondary),
              ),
            ],
            context.sp.xl.h,
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(context.s.great),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

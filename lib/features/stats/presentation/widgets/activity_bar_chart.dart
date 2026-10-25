import 'package:flutter/material.dart';
import 'package:grainly/core/theme/app_gradients.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/features/stats/domain/activity_stats.dart';

class ActivityBarChart extends StatelessWidget {
  const ActivityBarChart({super.key, required this.buckets});

  final List<StatsBucket> buckets;

  static const double _height = 190;
  static const double _maxBar = 112;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final text = context.text;

    var maxCount = 1;
    for (final bucket in buckets) {
      if (bucket.count > maxCount) maxCount = bucket.count;
    }

    return SizedBox(
      height: _height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < buckets.length; i++)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${buckets[i].count}',
                    style: text.labelMedium?.copyWith(
                      color: i == buckets.length - 1
                          ? scheme.onSurface
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: 8 + (_maxBar - 8) * buckets[i].count / maxCount,
                    ),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, height, _) {
                      return Container(
                        width: 18,
                        height: height,
                        decoration: BoxDecoration(
                          gradient: i == buckets.length - 1
                              ? AppGradients.accent(scheme)
                              : AppGradients.flat(
                                  scheme.surfaceContainerHighest,
                                ),
                          borderRadius: BorderRadius.circular(9),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    buckets[i].label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

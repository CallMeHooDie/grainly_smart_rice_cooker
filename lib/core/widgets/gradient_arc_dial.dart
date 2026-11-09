import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grainly/core/theme/theme_extensions.dart';

class GradientArcDial extends StatefulWidget {
  const GradientArcDial({
    super.key,
    required this.ratio,
    required this.child,
    this.onChanged,
    this.startLabel,
    this.endLabel,
    this.pulsing = false,
  });

  final double ratio;
  final Widget child;
  final ValueChanged<double>? onChanged;
  final String? startLabel;
  final String? endLabel;
  final bool pulsing;

  @override
  State<GradientArcDial> createState() => _GradientArcDialState();
}

class _GradientArcDialState extends State<GradientArcDial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    if (widget.pulsing) _pulse.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(GradientArcDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pulsing == oldWidget.pulsing) return;
    if (widget.pulsing) {
      _pulse.repeat(reverse: true);
    } else {
      _pulse.animateTo(0, duration: const Duration(milliseconds: 300));
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _update(Offset position, _DialGeometry geometry) {
    widget.onChanged?.call(geometry.ratioFor(position));
  }

  Widget _label(Offset anchor, String label) {
    final scheme = context.colors;
    return Positioned(
      left: anchor.dx - 28,
      top: anchor.dy + 18,
      width: 56,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: context.text.labelMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.min(constraints.maxWidth, 340.0);
        final geometry = _DialGeometry(width);
        final scheme = context.colors;

        Widget dial = SizedBox(
          width: width,
          height: geometry.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _pulse,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: _DialPainter(
                        geometry: geometry,
                        scheme: scheme,
                        ratio: widget.ratio.clamp(0.0, 1.0).toDouble(),
                        glow: _pulse.value,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: geometry.center.dx - geometry.innerRadius,
                top: geometry.center.dy - geometry.innerRadius,
                width: geometry.innerRadius * 2,
                height: geometry.innerRadius * 2,
                child: Center(child: widget.child),
              ),
              if (widget.startLabel != null)
                _label(geometry.pointAt(0), widget.startLabel!),
              if (widget.endLabel != null)
                _label(geometry.pointAt(1), widget.endLabel!),
            ],
          ),
        );

        if (widget.onChanged != null) {
          dial = RawGestureDetector(
            gestures: <Type, GestureRecognizerFactory>{
              EagerGestureRecognizer:
                  GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
                () => EagerGestureRecognizer(),
                (EagerGestureRecognizer instance) {},
              ),
            },
            child: Listener(
              behavior: HitTestBehavior.opaque,
              onPointerDown: (event) => _update(event.localPosition, geometry),
              onPointerMove: (event) => _update(event.localPosition, geometry),
              child: dial,
            ),
          );
        }

        return Center(child: dial);
      },
    );
  }
}

class _DialGeometry {
  _DialGeometry(this.width)
      : center = Offset(width / 2, width / 2),
        arcRadius = width / 2 - 24,
        innerRadius = width / 2 - 24 - 22,
        height = width * 0.9;

  static const double startAngle = math.pi - 0.35;
  static const double sweep = math.pi + 0.7;
  static const double strokeWidth = 10;

  final double width;
  final double height;
  final Offset center;
  final double arcRadius;
  final double innerRadius;

  Offset pointAt(double ratio) {
    final angle = startAngle + sweep * ratio;
    return center + Offset(math.cos(angle), math.sin(angle)) * arcRadius;
  }

  double ratioFor(Offset position) {
    final dx = position.dx - center.dx;
    final dy = position.dy - center.dy;
    var relative = (math.atan2(dy, dx) - startAngle) % (2 * math.pi);
    if (relative < 0) relative += 2 * math.pi;
    if (relative <= sweep) return relative / sweep;
    const gap = 2 * math.pi - sweep;
    return (relative - sweep) < gap / 2 ? 1.0 : 0.0;
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({
    required this.geometry,
    required this.scheme,
    required this.ratio,
    required this.glow,
  });

  final _DialGeometry geometry;
  final ColorScheme scheme;
  final double ratio;
  final double glow;

  Shader _arcShader(Rect rect, double opacity) {
    return SweepGradient(
      startAngle: 0,
      endAngle: _DialGeometry.sweep,
      colors: [
        scheme.tertiary.faded(opacity),
        scheme.primary.faded(opacity),
        scheme.secondary.faded(opacity),
      ],
      transform: const GradientRotation(_DialGeometry.startAngle),
    ).createShader(rect);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final g = geometry;
    final arcRect = Rect.fromCircle(center: g.center, radius: g.arcRadius);

    final glowRect = Rect.fromCircle(
      center: g.center,
      radius: g.arcRadius * 1.1,
    );
    canvas.drawCircle(
      g.center,
      g.arcRadius * 1.1,
      Paint()
        ..shader = RadialGradient(
          colors: [
            scheme.primary.faded(0.18 + 0.12 * glow),
            scheme.primary.faded(0),
          ],
        ).createShader(glowRect),
    );

    canvas.drawCircle(
      g.center + const Offset(0, 10),
      g.innerRadius,
      Paint()
        ..color = Colors.black.faded(0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );

    canvas.drawCircle(
      g.center,
      g.innerRadius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.35),
          radius: 0.95,
          colors: [
            scheme.surfaceContainerHighest,
            scheme.surfaceContainerHigh,
          ],
        ).createShader(
          Rect.fromCircle(center: g.center, radius: g.innerRadius),
        ),
    );

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _DialGeometry.strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = _arcShader(arcRect, 0.22);
    canvas.drawArc(
      arcRect,
      _DialGeometry.startAngle,
      _DialGeometry.sweep,
      false,
      track,
    );

    if (ratio > 0.001) {
      final active = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _DialGeometry.strokeWidth
        ..strokeCap = StrokeCap.round
        ..shader = _arcShader(arcRect, 1);
      canvas.drawArc(
        arcRect,
        _DialGeometry.startAngle,
        _DialGeometry.sweep * ratio,
        false,
        active,
      );
    }

    final thumb = g.pointAt(ratio);
    canvas.drawCircle(
      thumb,
      17,
      Paint()
        ..color = scheme.onSurface.faded(0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawCircle(thumb, 11, Paint()..color = scheme.onSurface);
  }

  @override
  bool shouldRepaint(covariant _DialPainter oldDelegate) {
    return oldDelegate.ratio != ratio ||
        oldDelegate.glow != glow ||
        oldDelegate.scheme != scheme ||
        oldDelegate.geometry.width != geometry.width;
  }
}

import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Fractions of the wheel radius.
const _centerRadius = 0.3;
const _labelDistance = 0.58;
const _labelDistanceRing = 0.55;
const _labelWidth = 0.75;
const _labelWidthCrowded = 0.62;
const _centerLabelWidth = 1.7;

/// Above this many sectors, labels get narrower and smaller.
const _crowded = 6;

const _familyAlpha = 0.85;
const _nuanceAlpha = 0.4;

class WheelSector {
  const WheelSector({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
}

class EmotionWheel extends StatelessWidget {
  const EmotionWheel({super.key, required this.sectors, this.center});

  final List<WheelSector> sectors;
  final WheelSector? center;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest.shortestSide;
        final radius = size / 2;
        final inner = center == null ? 0.0 : radius * _centerRadius;
        final sweep = 2 * pi / sectors.length;
        final style = theme.textTheme.labelLarge?.copyWith(
          color: Colors.black87,
          fontSize: sectors.length > _crowded ? 13 : 16,
        );
        Widget area(WheelSector s, Path path) => Positioned.fill(
          child: Semantics(
            button: true,
            selected: s.selected,
            label: s.label,
            excludeSemantics: true,
            child: ClipPath(
              clipper: _PathClipper(path),
              child: Material(
                color: s.selected
                    ? s.color
                    : s.color.withValues(
                        alpha: center == null ? _familyAlpha : _nuanceAlpha,
                      ),
                child: InkWell(onTap: s.onTap),
              ),
            ),
          ),
        );
        return Stack(
          children: [
            for (var i = 0; i < sectors.length; i++)
              area(
                sectors[i],
                _sectorPath(radius, inner, -pi / 2 + i * sweep, sweep),
              ),
            IgnorePointer(
              child: CustomPaint(
                size: Size.square(size),
                painter: _Separators(
                  count: sectors.length,
                  inner: inner,
                  color: theme.colorScheme.surface,
                ),
              ),
            ),
            for (var i = 0; i < sectors.length; i++)
              _label(
                sectors[i],
                radius,
                inner +
                    (radius - inner) *
                        (center == null ? _labelDistance : _labelDistanceRing),
                -pi / 2 + (i + 0.5) * sweep,
                (radius - inner) *
                    (sectors.length > _crowded
                        ? _labelWidthCrowded
                        : _labelWidth),
                style,
              ),
            if (center case final c?) ...[
              area(
                c,
                Path()..addOval(
                  Rect.fromCircle(
                    center: Offset(radius, radius),
                    radius: inner - 2,
                  ),
                ),
              ),
              _label(c, radius, 0, 0, inner * _centerLabelWidth, style),
            ],
          ],
        );
      },
    );
  }

  Widget _label(
    WheelSector s,
    double radius,
    double distance,
    double angle,
    double width,
    TextStyle? style,
  ) {
    final x = radius + distance * cos(angle);
    final y = radius + distance * sin(angle);
    return Positioned(
      left: x - width / 2,
      top: y - 24,
      width: width,
      height: 48,
      child: IgnorePointer(
        child: Center(
          child: Text(
            s.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: s.selected
                ? style?.copyWith(
                    fontWeight: FontWeight.w900,
                    decoration: TextDecoration.underline,
                  )
                : style,
          ),
        ),
      ),
    );
  }
}

Path _sectorPath(double radius, double inner, double start, double sweep) {
  final c = Offset(radius, radius);
  final outerRect = Rect.fromCircle(center: c, radius: radius);
  final path = Path();
  if (inner == 0) {
    path
      ..moveTo(c.dx, c.dy)
      ..arcTo(outerRect, start, sweep, false)
      ..close();
  } else {
    path
      ..arcTo(outerRect, start, sweep, true)
      ..arcTo(
        Rect.fromCircle(center: c, radius: inner),
        start + sweep,
        -sweep,
        false,
      )
      ..close();
  }
  return path;
}

class _PathClipper extends CustomClipper<Path> {
  const _PathClipper(this.path);

  final Path path;

  @override
  Path getClip(Size size) => path;

  @override
  bool shouldReclip(_PathClipper old) => old.path != path;
}

class _Separators extends CustomPainter {
  const _Separators({
    required this.count,
    required this.inner,
    required this.color,
  });

  final int count;
  final double inner;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2;
    final c = Offset(r, r);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3;
    for (var i = 0; i < count; i++) {
      final a = -pi / 2 + i * 2 * pi / count;
      final d = Offset(cos(a), sin(a));
      canvas.drawLine(c + d * inner, c + d * r, paint);
    }
    if (inner > 0) {
      canvas.drawCircle(
        c,
        inner,
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }
  }

  @override
  bool shouldRepaint(_Separators old) =>
      old.count != count || old.inner != inner || old.color != color;
}

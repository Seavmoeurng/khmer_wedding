import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Stylized golden lotus / kbach-inspired mark.
class LotusMark extends StatelessWidget {
  final double size;
  final Color color;
  const LotusMark({
    super.key,
    this.size = 96,
    this.color = const Color(0xFFC8A24A),
  });

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _LotusPainter(color));
}

class _LotusPainter extends CustomPainter {
  final Color color;
  _LotusPainter(this.color);

  @override
  void paint(Canvas canvas, Size s) {
    final c = Offset(s.width / 2, s.height * .62);
    final r = s.width * .42;
    final fill = Paint()..color = color.withValues(alpha: .22);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s.width * .025;

    Path petal(double len, double w) => Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(w, -len * .5, 0, -len)
      ..quadraticBezierTo(-w, -len * .5, 0, 0);

    for (final a in [-70.0, -35.0, 35.0, 70.0, 0.0]) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(a * math.pi / 180);
      final len = a == 0 ? r * 1.35 : r * 1.1;
      final p = petal(len, r * .4);
      canvas.drawPath(p, fill);
      canvas.drawPath(p, line);
      canvas.restore();
    }
    canvas.drawArc(
      Rect.fromCenter(center: c, width: r * 1.6, height: r * .7),
      0,
      math.pi,
      false,
      line,
    );
    canvas.drawCircle(
      Offset(c.dx, c.dy + r * .55),
      s.width * .03,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_LotusPainter o) => o.color != color;
}

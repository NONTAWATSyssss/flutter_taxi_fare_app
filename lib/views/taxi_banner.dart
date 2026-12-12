import 'package:material_ui/material_ui.dart';

import '../taxi_theme.dart';

/// The same skyline sits behind the taxi on both screens.
class TaxiBanner extends StatelessWidget {
  const TaxiBanner({super.key, this.height = 216});

  final double height;

  @override
  Widget build(BuildContext context) {
    final logoSize = height.clamp(0.0, 216.0) * 184 / 216;
    return SizedBox(
      width: double.infinity,
      height: height,
      child: CustomPaint(
        painter: const _Skyline(),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            'assets/images/logo.png',
            width: logoSize,
            height: logoSize,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}

class _Skyline extends CustomPainter {
  const _Skyline();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.height / 216).clamp(0.01, 1.0);
    final w = size.width / scale;
    final h = size.height / scale;
    final center = w / 2;
    canvas.clipRect(Offset.zero & size);
    canvas.scale(scale);
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [taxiGold, Color(0xFFFFE79C)],
        ).createShader(Rect.fromLTWH(0, h - 216, w, 180)),
    );
    canvas.save();
    canvas.translate(center, h - 216);
    canvas.drawCircle(
      const Offset(0, 114),
      101,
      Paint()..color = const Color(0x55FFF9DE),
    );

    // Repeat the distant blocks for wide windows, keeping the towers by the car.
    final blocks = Paint()..color = const Color(0x33DA9300);
    const heights = [46.0, 74.0, 59.0, 86.0, 42.0, 61.0, 50.0, 68.0];
    final count = (center / 26).ceil();
    for (var i = -count; i < count; i++) {
      final height = heights[i % heights.length];
      canvas.drawRect(Rect.fromLTWH(i * 26, 180 - height, 24, height), blocks);
    }
    final towers = Paint()..color = const Color(0x50D08A00);
    final windows = Paint()..color = const Color(0x70FFF0B2);
    void tower(double x, double y, double width) {
      canvas.drawRect(Rect.fromLTRB(x, y, x + width, 180), towers);
      for (var line = y + 7; line < 155; line += 8) {
        canvas.drawRect(Rect.fromLTWH(x + 4, line, width - 8, 2), windows);
      }
    }

    // Stepped roof and antenna on the left, a cutaway tower on the right.
    tower(-202, 121, 22);
    tower(-172, 80, 30);
    tower(-166, 65, 18);
    canvas.drawRect(const Rect.fromLTWH(-158, 43, 2, 22), towers);
    tower(-135, 111, 28);
    tower(100, 109, 26);
    tower(135, 96, 34);
    tower(135, 60, 22);
    tower(157, 78, 12);
    tower(175, 126, 32);
    canvas.restore();

    final ground = Path()
      ..moveTo(0, h - 40)
      ..quadraticBezierTo(center, h - 103, w, h - 40)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(ground, Paint()..color = canvasColor);
    final shadow = Rect.fromCenter(
      center: Offset(center, h - 23),
      width: 174,
      height: 12,
    );
    canvas.drawOval(
        shadow,
        Paint()
          ..color = const Color(0x36181D27)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
  }

  @override
  bool shouldRepaint(_Skyline oldDelegate) => false;
}

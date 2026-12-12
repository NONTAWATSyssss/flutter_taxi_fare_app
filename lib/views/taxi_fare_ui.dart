import 'package:material_ui/material_ui.dart';

import '../taxi_theme.dart';
import 'taxi_banner.dart';
import 'taxi_fare.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final _distance = TextEditingController();
  final _traffic = TextEditingController();
  final _resultKey = GlobalKey();
  double _fare = 0;

  @override
  void dispose() {
    _distance.dispose();
    _traffic.dispose();
    super.dispose();
  }

  void _warn(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline_rounded, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }

  double? _parse(String input) {
    if (!RegExp(r'^(?:[0-9]+\.?[0-9]*|\.[0-9]+)$').hasMatch(input)) return null;
    return double.tryParse(input);
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final distance = _distance.text.trim();
    final traffic = _traffic.text.trim();
    if (distance.isEmpty || traffic.isEmpty) {
      _warn('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }
    final km = _parse(distance);
    final minutes = _parse(traffic);
    if (km == null || !km.isFinite || km <= 0) {
      _warn('กรุณากรอกระยะทางมากกว่า 0 กิโลเมตร');
      return;
    }
    if (minutes == null || !minutes.isFinite || minutes < 0) {
      _warn('กรุณากรอกเวลารถติดตั้งแต่ 0 นาทีขึ้นไป');
      return;
    }
    final fare = calculateTaxiFare(km, minutes);
    if (fare >= 1e21) {
      _warn('ค่าที่กรอกสูงเกินไป กรุณาตรวจสอบข้อมูล');
      return;
    }
    setState(() => _fare = fare);
    Scrollable.ensureVisible(
      _resultKey.currentContext!,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      duration: const Duration(milliseconds: 250),
    );
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    _distance.clear();
    _traffic.clear();
    setState(() => _fare = 0);
  }

  Widget _field({
    required String label,
    required String emoji,
    required String hint,
    required TextEditingController controller,
    required TextInputAction action,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                  color: ink,
                ),
              ),
            ),
            const SizedBox(width: 6),
            ExcludeSemantics(
              child: Text(
                emoji,
                style: const TextStyle(
                  fontFamily: 'Segoe UI Emoji',
                  fontFamilyFallback: ['Apple Color Emoji', 'Noto Color Emoji'],
                  fontSize: 17,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: action,
          onSubmitted:
              action == TextInputAction.done ? (_) => _calculate() : null,
          onChanged: (_) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            if (_fare != 0) setState(() => _fare = 0);
          },
          style: const TextStyle(
            color: ink,
            fontSize: 18,
            height: 1.35,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Taxi Fare')),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              TaxiBanner(
                  height: (MediaQuery.sizeOf(context).height * .24)
                      .clamp(152.0, 216.0)),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal:
                        MediaQuery.sizeOf(context).width < 360 ? 20 : 28,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      const Text(
                        'คำนวณค่าโดยสารแท็กซี่',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: ink,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                            height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      _field(
                        label: 'ระยะทาง (กิโลเมตร)',
                        emoji: '🛣️',
                        hint: 'กรุณากรอกระยะทาง',
                        controller: _distance,
                        action: TextInputAction.next,
                      ),
                      const SizedBox(height: 20),
                      _field(
                        label: 'เวลารถติด (นาที)',
                        emoji: '⏰',
                        hint: 'กรุณากรอกเวลารถติด',
                        controller: _traffic,
                        action: TextInputAction.done,
                      ),
                      const SizedBox(height: 26),
                      ElevatedButton.icon(
                        onPressed: _calculate,
                        icon: const Icon(Icons.calculate_outlined, size: 22),
                        label: const Text('คำนวณค่าโดยสาร'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _reset,
                        icon: const Icon(Icons.restart_alt_rounded, size: 21),
                        label: const Text('ยกเลิก'),
                      ),
                      const SizedBox(height: 22),
                      _FareResult(key: _resultKey, fare: _fare),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FareResult extends StatelessWidget {
  const _FareResult({super.key, required this.fare});

  final double fare;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: ink,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
                color: Color(0x21181D27), offset: Offset(0, 7), blurRadius: 16),
          ],
        ),
        child: CustomPaint(
          painter: const _RoutePainter(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 19),
            child: Column(
              children: [
                const Text('ค่าโดยสารแท็กซี่',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      height: 1.5,
                    )),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: Text(
                      fare.toStringAsFixed(2),
                      key: ValueKey(fare),
                      style: const TextStyle(
                        color: taxiGold,
                        fontWeight: FontWeight.w600,
                        fontSize: 46,
                        letterSpacing: 0.3,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
                const Text('บาท',
                    style: TextStyle(
                      color: Color(0xFFD4D7DE),
                      fontSize: 15,
                      height: 1.5,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  const _RoutePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final start = Offset(w * .18, h * .72);
    final end = Offset(w * .83, h * .32);
    final route = Path()
      ..moveTo(-4, h * .23)
      ..cubicTo(w * .32, h * .08, -15, h * .85, start.dx, start.dy)
      ..moveTo(w + 4, h * .76)
      ..cubicTo(w * .67, h, w + 24, h * .19, end.dx, end.dy);
    final paint = Paint()
      ..color = const Color(0x64FFDA78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    for (final segment in route.computeMetrics()) {
      for (double i = 0; i < segment.length - 7; i += 9) {
        canvas.drawPath(segment.extractPath(i, i + 3), paint);
      }
    }
    paint.color = const Color(0xB3FFDA78);
    canvas.drawCircle(start, 5, paint);
    canvas.drawCircle(end, 5, paint);
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(end, 2, paint);
  }

  @override
  bool shouldRepaint(_RoutePainter oldDelegate) => false;
}

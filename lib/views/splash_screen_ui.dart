import 'dart:async';
import 'dart:math' show min;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../taxi_theme.dart';
import 'taxi_banner.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const TaxiFareUi()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth,
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        TaxiBanner(
                          height: min(
                            constraints.maxHeight - 340,
                            constraints.maxHeight * .49,
                          ).clamp(216.0, 520.0),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Taxi Fare Calculator',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.6,
                            height: 1.3,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'คำนวณค่าโดยสารแท็กซี่',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 17, height: 1.5, color: muted),
                        ),
                        const SizedBox(height: 30),
                        const SizedBox.square(
                          dimension: 32,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            strokeCap: StrokeCap.round,
                            backgroundColor: Color(0xFFF3EAD3),
                            color: Color(0xFFDF9B00),
                            semanticsLabel: 'กำลังเปิดแอป',
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                    const _DeveloperCredit(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DeveloperCredit extends StatelessWidget {
  const _DeveloperCredit();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: DefaultTextStyle(
        style: const TextStyle(
          fontFamily: 'Kanit',
          color: muted,
          fontSize: 13,
          height: 1.5,
        ),
        textAlign: TextAlign.center,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: taxiGold, width: 2),
              ),
              child: const CircleAvatar(
                radius: 39,
                backgroundImage: AssetImage('assets/images/Profile.png'),
              ),
            ),
            const SizedBox(height: 10),
            const Text('พัฒนาโดย'),
            const Text(
              'S6952D10016 นนธวัฒน์ เหมคุณ',
              style: TextStyle(
                  fontSize: 14, color: ink, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

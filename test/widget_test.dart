import 'package:flutter_taxi_fare_app/main.dart';
import 'package:flutter_taxi_fare_app/views/taxi_fare_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final distance = find.byType(TextField).first;
  final traffic = find.byType(TextField).last;
  final calculate = find.text('คำนวณค่าโดยสาร');

  Future<void> openCalculator(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(412, 915);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  }

  testWidgets('splash shows credits and is replaced by calculator',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Taxi Fare Calculator'), findsOneWidget);
    expect(find.text('S6952D10016 นนธวัฒน์ เหมคุณ'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(TaxiFareUi), findsOneWidget);
    expect(find.text('🛣️'), findsOneWidget);
    expect(find.text('⏰'), findsOneWidget);
    expect(find.text('0.00'), findsOneWidget);
    expect(Navigator.canPop(tester.element(find.byType(TaxiFareUi))), isFalse);
  });

  testWidgets('calculates a fare then cancels and clears both inputs',
      (tester) async {
    await openCalculator(tester);
    await tester.enterText(distance, '25');
    await tester.enterText(traffic, '7');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('224.50'), findsOneWidget);

    await tester.tap(find.text('ยกเลิก'));
    await tester.pumpAndSettle();
    expect(find.text('0.00'), findsOneWidget);
    for (final field in tester.widgetList<TextField>(find.byType(TextField))) {
      expect(field.controller!.text, isEmpty);
    }
  });

  testWidgets('warns for missing or invalid data and accepts zero traffic',
      (tester) async {
    await openCalculator(tester);
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกข้อมูลให้ครบถ้วน'), findsOneWidget);
    await tester.enterText(distance, '1.5');
    await tester.enterText(traffic, '-2');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกเวลารถติดตั้งแต่ 0 นาทีขึ้นไป'), findsOneWidget);
    await tester.enterText(traffic, '0');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('38.25'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    await tester.enterText(distance, 'abc');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกระยะทางมากกว่า 0 กิโลเมตร'), findsOneWidget);
    expect(find.text('0.00'), findsOneWidget);
  });

  testWidgets('calculator scrolls to the result on a short screen',
      (tester) async {
    await openCalculator(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    await tester.enterText(distance, '2');
    await tester.enterText(traffic, '0');
    await tester.ensureVisible(calculate);
    await tester.pumpAndSettle();
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('41.50').hitTestable(), findsOneWidget);
  });
}

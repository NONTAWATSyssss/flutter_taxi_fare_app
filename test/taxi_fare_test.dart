import 'package:flutter_taxi_fare_app/views/taxi_fare.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('first kilometer and incremental rate boundaries', () {
    final expected = <double, double>{
      0.5: 35,
      1: 35,
      1.5: 38.25,
      10: 93.50,
      11: 100.50,
      20: 163.50,
      21: 171.50,
      40: 323.50,
      41: 332,
      60: 493.50,
      61: 502.50,
      80: 673.50,
      81: 684,
      90: 778.50,
    };
    expected.forEach((km, fare) {
      expect(calculateTaxiFare(km, 0), fare, reason: '$km km');
    });
  });

  test('adds three baht per minute in traffic', () {
    expect(calculateTaxiFare(25, 7), 224.50);
    expect(calculateTaxiFare(0.7, 1.5), 39.50);
  });

  test('rejects nonpositive distance, negative time and nonfinite inputs', () {
    for (final value in [0.0, -1.0, double.infinity, double.nan]) {
      expect(() => calculateTaxiFare(value, 0), throwsArgumentError);
    }
    for (final value in [-1.0, double.infinity, double.nan]) {
      expect(() => calculateTaxiFare(1, value), throwsArgumentError);
    }
  });
}

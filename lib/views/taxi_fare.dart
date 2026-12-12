import 'dart:math';

/// Fare in baht. Each rate applies only to the part of the trip in its band.
double calculateTaxiFare(double kilometers, double trafficMinutes) {
  if (!kilometers.isFinite || kilometers <= 0) {
    throw ArgumentError.value(kilometers, 'kilometers');
  }
  if (!trafficMinutes.isFinite || trafficMinutes < 0) {
    throw ArgumentError.value(trafficMinutes, 'trafficMinutes');
  }

  const bands = [
    (until: 10.0, rate: 6.50),
    (until: 20.0, rate: 7.00),
    (until: 40.0, rate: 8.00),
    (until: 60.0, rate: 8.50),
    (until: 80.0, rate: 9.00),
    (until: double.infinity, rate: 10.50),
  ];

  var fare = 35.0 + trafficMinutes * 3.0;
  var from = 1.0;
  for (final band in bands) {
    if (kilometers <= from) break;
    fare += (min(kilometers, band.until) - from) * band.rate;
    from = band.until;
  }
  return fare;
}

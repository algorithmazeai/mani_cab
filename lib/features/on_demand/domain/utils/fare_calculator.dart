enum VehicleType {
  sedan,
  suv,
  luxury,
}

class FareCalculator {
  /// Base rates for each vehicle type.
  static const Map<VehicleType, double> baseFares = {
    VehicleType.sedan: 40.0,
    VehicleType.suv: 60.0,
    VehicleType.luxury: 100.0,
  };

  /// Rates per kilometer.
  static const Map<VehicleType, double> kmRates = {
    VehicleType.sedan: 12.0,
    VehicleType.suv: 18.0,
    VehicleType.luxury: 25.0,
  };

  /// Rates per minute.
  static const Map<VehicleType, double> minuteRates = {
    VehicleType.sedan: 2.0,
    VehicleType.suv: 3.0,
    VehicleType.luxury: 4.0,
  };

  /// Calculates the fare using the formula:
  /// Fare = (BaseFare + (DistanceKm * KmRate) + (DurationMin * MinuteRate)) * SurgeMultiplier
  static double calculateFare({
    required double distanceKm,
    required double durationMinutes,
    required VehicleType vehicleType,
    double surgeMultiplier = 1.0,
  }) {
    final baseFare = baseFares[vehicleType] ?? 40.0;
    final kmRate = kmRates[vehicleType] ?? 12.0;
    final minuteRate = minuteRates[vehicleType] ?? 2.0;

    final baseRouteFare = baseFare + (distanceKm * kmRate) + (durationMinutes * minuteRate);
    final totalFare = baseRouteFare * surgeMultiplier;

    // Round to 2 decimal places to ensure deterministic pricing.
    return double.parse(totalFare.toStringAsFixed(2));
  }
}

class AppConstants {
  AppConstants._();

  // Spacing
  static const double paddingXs = 4.0;
  static const double paddingSm = 8.0;
  static const double paddingMd = 12.0;
  static const double paddingLg = 16.0;
  static const double paddingXl = 20.0;
  static const double padding2xl = 24.0;
  static const double padding3xl = 28.0;
  static const double padding4xl = 32.0;

  // Border radii
  static const double radiusSm = 10.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 14.0;
  static const double radiusXl = 16.0;
  static const double radius2xl = 20.0;
  static const double radius3xl = 24.0;
  static const double radiusFull = 999.0;

  // FX Rates (UI only)
  static const Map<String, double> fxRates = {
    'GBP': 356.20,
    'USD': 279.85,
    'AED': 76.10,
    'EUR': 310.45,
    'PKR': 1.0,
    'SAR': 74.50,
  };

  static const Map<String, String> fxFees = {
    'GBP': '£1.49',
    'USD': '\$1.99',
    'AED': 'د.إ 5',
    'EUR': '€1.49',
    'SAR': '﷼5.50',
  };

  static const Map<String, String> deliveryTimes = {
    'GBP': 'Instant ⚡',
    'USD': 'Instant ⚡',
    'AED': 'Instant ⚡',
    'EUR': '1–2 hrs',
    'SAR': 'Instant ⚡',
  };
}

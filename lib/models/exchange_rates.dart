class ExchangeRates {
  final String base;
  final DateTime timestamp;
  final Map<String, double> rates;

  ExchangeRates({
    required this.base,
    required this.timestamp,
    required this.rates,
  });

  factory ExchangeRates.fromJson(Map<String, dynamic> json) {
    final ratesMap = <String, double>{};
    (json['rates'] as Map<String, dynamic>).forEach((key, value) {
      ratesMap[key] = (value as num).toDouble();
    });

    return ExchangeRates(
      base: json['base'] as String,
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (json['timestamp'] as int) * 1000,
      ),
      rates: ratesMap,
    );
  }
}

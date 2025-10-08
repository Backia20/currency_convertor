import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/exchange_rates.dart';

class ApiService {
  static const String appId = "40a9613a52354e26a414b7adfc8162a9";
  static const String baseUrl ="https://openexchangerates.org/api/latest.json?app_id=$appId";

  static Future<ExchangeRates> fetchExchangeRates() async {
    final url = Uri.parse(baseUrl);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body) as Map<String, dynamic>;
      return ExchangeRates.fromJson(jsonBody);
    } else {
      throw Exception("Failed to load exchange rates: ${response.statusCode}");
    }
  }

  static double convertCurrency({
    required double amount,
    required String from,
    required String to,
    required ExchangeRates rates,
  }) {
    if (from == rates.base) {
      final rateTo = rates.rates[to];
      if (rateTo == null) throw Exception("Unknown currency: $to");
      return amount * rateTo;
    } else {
      final rateFrom = rates.rates[from];
      final rateTo = rates.rates[to];
      if (rateFrom == null || rateTo == null) {
        throw Exception("Unknown currency: $from or $to");
      }
      final amountInBase = amount / rateFrom;
      return amountInBase * rateTo;
    }
  }
}

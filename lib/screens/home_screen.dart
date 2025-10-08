import 'package:flutter/material.dart';
import 'package:currency_convertor/models/exchange_rates.dart';
import 'package:currency_convertor/services/api_service.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ExchangeRates? _rates;
  bool _loading = true;

  String? _from;
  String? _to;
  double _amount = 0.0;
  double? _converted;

  @override
  void initState() {
    super.initState();
    _loadRates();
  }

  void _loadRates() async {
    try {
      final rates = await ApiService.fetchExchangeRates();
      setState(() {
        _rates = rates;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      debugPrint("Error fetching rates: $e");
    }
  }

  void _updateConversion() {
    if (_rates != null && _from != null && _to != null && _amount > 0) {
      setState(() {
        _converted = ApiService.convertCurrency(
          amount: _amount,
          from: _from!,
          to: _to!,
          rates: _rates!,
        );
      });
    } else {
      setState(() {
        _converted = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CURRENCY CONVERTOR"),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),

              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: "Enter amount",

                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (val) {
                      _amount = double.tryParse(val) ?? 0.0;
                      _updateConversion();
                    },
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Text("From: "),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButton<String>(
                          hint: const Text("Select currency"),
                          value: _from,
                          isExpanded: true,
                          items: _rates!.rates.keys.map((code) {
                            return DropdownMenuItem(
                              value: code,
                              child: Text(code),
                            );
                          }).toList(),
                          onChanged: (val) {
                            _from = val;
                            _updateConversion();
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Text("To: "),
                      const SizedBox(width: 30),
                      Expanded(
                        child: DropdownButton<String>(
                          hint: const Text("Select currency"),
                          value: _to,
                          isExpanded: true,
                          items: _rates!.rates.keys.map((code) {
                            return DropdownMenuItem(
                              value: code,
                              child: Text(code),
                            );
                          }).toList(),
                          onChanged: (val) {
                            _to = val;
                            _updateConversion();
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  if (_converted != null)
                    Text(
                      "$_amount $_from = ${_converted!.toStringAsFixed(2)} $_to",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  if (_from == null || _to == null)
                    const Text(
                      "Please select both currencies",
                      style: TextStyle(color: Colors.grey),
                    ),
                ],
              ),
            ),
    );
  }
}

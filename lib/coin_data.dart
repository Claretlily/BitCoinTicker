import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR'
];

const List<String> cryptoList = [
  'BTC',
  'ETH',
  'LTC',
];
const Map<String, String> cryptoIds = {
  'BTC': 'bitcoin',
  'ETH': 'ethereum',
  'LTC': 'litecoin',
};

class CoinData {
  Future<Map<String, double>> getCoinData(String currency) async {
    String ids = cryptoIds.values.join(',');
    String url =
        'https://api.coingecko.com/api/v3/simple/price?ids=$ids&vs_currencies=${currency.toLowerCase()}';

    try {
      final response = await http.get(Uri.parse(url));
      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('BODY: ${response.body}');

      final data = jsonDecode(response.body);

      Map<String, double> result = {};
      cryptoIds.forEach((symbol, id) {
        result[symbol] = (data[id][currency.toLowerCase()] ?? 0).toDouble();
      });
      return result;
    } catch (e) {
      print(e);
      return {};
    }
  }
}

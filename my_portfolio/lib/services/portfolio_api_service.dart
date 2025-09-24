import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_portfolio/models/portfolio.dart';

class PortfolioApiService {
  static const String _jsonUrl =
      'https://api.jsonbin.io/v3/b/68948de87b4b8670d8afa721'; // Replace with your hosted JSON URL

  Future<Portfolio> fetchPortfolio() async {
    final response = await http.get(Uri.parse(_jsonUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Portfolio.fromJson(data);
    } else {
      throw Exception('Failed to load portfolio from API');
    }
  }
}

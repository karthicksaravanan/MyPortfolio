import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:my_portfolio/services/portfolio_api_service.dart';

class PortfolioProvider with ChangeNotifier {
  Portfolio? _portfolio;
  bool _isLoading = false;
  String? _error;
  final PortfolioApiService _apiService = PortfolioApiService();

  Portfolio? get portfolio => _portfolio;
  bool get isLoading => _isLoading;
  String? get error => _error;

  PortfolioProvider() {
    fetchPortfolio();
  }

  Future<void> fetchPortfolio() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _portfolio = await _apiService.fetchPortfolio();
    } catch (e) {
      // Fallback to local asset if API fetch fails
      try {
        final String localResponse =
            await rootBundle.loadString('data/portfolio_data.json');
        final localData = json.decode(localResponse);
        _portfolio = Portfolio.fromJson(localData);
        _error = 'Failed to fetch from API, loaded local data.';
      } catch (localError) {
        _error = 'Error fetching data from API and local: $localError';
      }
    }

    _isLoading = false;
    notifyListeners();
  }
}

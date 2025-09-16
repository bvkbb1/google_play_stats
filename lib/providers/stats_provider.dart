import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/install_stats.dart';

class StatsProvider extends ChangeNotifier {
  // static const String host = "10.10.200.240";
  static const String host = "10.10.200.153";
  static const String baseUrl = 'http://${host}:3000';

  StatsResponse? _statsResponse;
  bool _isLoading = false;
  String? _error;

  // Filter properties
  String _selectedType = 'overview';
  String? _selectedCountry;
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _endDate = DateTime.now();

  // Getters
  StatsResponse? get statsResponse => _statsResponse;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedType => _selectedType;
  String? get selectedCountry => _selectedCountry;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;

  List<String> get availableCountries => [
        'AE',
        'AT',
        'BT',
        'CA',
        'DE',
        'ES',
        'GB',
        'IN',
        'JM',
        'JP',
        'KE',
        'LK',
        'MU',
        'NE',
        'NG',
        'NP',
        'PL',
        'SO',
        'TH',
        'TR',
        'US'
      ];

  List<String> get availableTypes => ['overview', 'country'];

  // Setters
  void setType(String type) {
    _selectedType = type;
    if (type == 'overview') {
      _selectedCountry = null;
    }
    notifyListeners();
  }

  void setCountry(String? country) {
    _selectedCountry = country;
    notifyListeners();
  }

  void setDateRange(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Future<void> fetchStats() async {
  //   _isLoading = true;
  //   _error = null;
  //   notifyListeners();

  //   try {
  //     String url =
  //         '$baseUrl/install-stats?type=$_selectedType&start=${_formatDate(_startDate)}&end=${_formatDate(_endDate)}';

  //     if (_selectedType == 'country' && _selectedCountry != null) {
  //       url += '&country=$_selectedCountry';
  //     }

  //     final response = await http.get(Uri.parse(url));

  //     if (response.statusCode == 200) {
  //       final jsonData = json.decode(response.body);
  //       _statsResponse = StatsResponse.fromJson(jsonData);
  //     } else {
  //       _error = 'Failed to load data. Status code: ${response.statusCode}';
  //     }
  //   } catch (e) {
  //     _error = 'Error fetching data: $e';
  //   }

  //   _isLoading = false;
  //   notifyListeners();
  // }

  Future<void> fetchStats() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // base URL with required params
      String url = '$baseUrl/install-stats?type=$_selectedType'
          '&start=${_formatDate(_startDate)}'
          '&end=${_formatDate(_endDate)}';

      // Always send country param, even if null
      if (_selectedType == 'country') {
        url += '&country=${_selectedCountry ?? 'null'}';
      } else {
        url += '&country=null';
      }

      print("url : ${url}");

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _statsResponse = StatsResponse.fromJson(jsonData);
      } else {
        _error = 'Failed to load data. Status code: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Error fetching data: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

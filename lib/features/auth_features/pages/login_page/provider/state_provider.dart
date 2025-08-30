import 'dart:convert';

import 'package:csc_picker_plus/model/select_status_model.dart';
import 'package:flutter/services.dart';

class LocationDataService {
  static final LocationDataService _instance = LocationDataService._internal();

  factory LocationDataService() => _instance;

  LocationDataService._internal();

  List<Country> _countries = [];
  List<Region> _states = [];
  List<City> _cities = [];

  List<Country> get countries => _countries;

  List<Region> get states => _states;

  List<City> get cities => _cities;

  /// Load all location data from assets
  Future<void> loadLocationData() async {
    await Future.wait([_loadCountries(), _loadStates(), _loadCities()]);
  }

  // Private loading methods
  Future<void> _loadCountries() async {
    final jsonString = await rootBundle.loadString('assets/json/country.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    _countries = _parseCountries(jsonList);
  }

  Future<void> _loadStates() async {
    final jsonString = await rootBundle.loadString('assets/json/state.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    _states = _parseStates(jsonList);
  }

  Future<void> _loadCities() async {
    final jsonString = await rootBundle.loadString('assets/json/city.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    _cities = _parseCities(jsonList);
  }

  // Private parsers
  List<Country> _parseCountries(List<dynamic> jsonList) {
    return jsonList.map((json) => Country.fromJson(json)).toList();
  }

  List<Region> _parseStates(List<dynamic> jsonList) {
    return jsonList.map((json) => Region.fromJson(json)).toList();
  }

  List<City> _parseCities(List<dynamic> jsonList) {
    return jsonList.map((json) => City.fromJson(json)).toList();
  }
}

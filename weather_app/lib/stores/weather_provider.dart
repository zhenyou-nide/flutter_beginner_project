import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherModel? _weatherData;
  String? _cityName;

  set cityName(String? value) {
    _cityName = value;
    notifyListeners();
  }

  String? get cityName => _cityName;

  set weatheData(WeatherModel weatherData) {
    _weatherData = weatherData;
    notifyListeners();
  }

  WeatherModel? get weatherData => _weatherData;
}

import 'package:flutter/material.dart';

class WeatherModel {
  const WeatherModel({
    required this.date,
    required this.temp,
    required this.minTemp,
    required this.maxTemp,
    required this.weatherStateName,
  });

  final DateTime date;
  final double temp;
  final double minTemp;
  final double maxTemp;
  final String weatherStateName;

  factory WeatherModel.fromJson(dynamic data) {
    var jsonData = data['forecast']['forecastday'][0]['day'];

    return WeatherModel(
      date: DateTime.parse(data['current']['last_updated']),
      temp: jsonData['avgtemp_c'],
      maxTemp: jsonData['maxtemp_c'],
      minTemp: jsonData['mintemp_c'],
      weatherStateName: jsonData['condition']['text'],
    );
  }

  @override
  String toString() {
    return 'tem = $temp  minTemp = $minTemp  date = $date';
  }

  String getImage() {
    final name = weatherStateName.toLowerCase();
    if (name.contains('sunny') || name.contains('clear') || name.contains('partly cloudy')) {
      return 'assets/images/clear.png';
    } else if (name.contains('snow') || name.contains('blizzard') || name.contains('sleet') || name.contains('freezing drizzle')) {
      return 'assets/images/snow.png';
    } else if (name.contains('fog') || name.contains('mist') || name.contains('cloud') || name.contains('overcast')) {
      return 'assets/images/cloudy.png';
    } else if (name.contains('rain') || name.contains('shower') || name.contains('drizzle')) {
      return 'assets/images/rainy.png';
    } else if (name.contains('thunder')) {
      return 'assets/images/thunderstorm.png';
    } else {
      return 'assets/images/clear.png';
    }
  }

  MaterialColor getThemeColor() {
    final name = weatherStateName.toLowerCase();
    if (name.contains('sunny') || name.contains('clear') || name.contains('partly cloudy')) {
      return Colors.orange;
    } else if (name.contains('snow') || name.contains('blizzard') || name.contains('sleet') || name.contains('freezing drizzle')) {
      return Colors.blue;
    } else if (name.contains('fog') || name.contains('mist') || name.contains('cloud') || name.contains('overcast')) {
      return Colors.blueGrey;
    } else if (name.contains('rain') || name.contains('shower') || name.contains('drizzle')) {
      return Colors.blue;
    } else if (name.contains('thunder')) {
      return Colors.deepPurple;
    } else {
      return Colors.orange;
    }
  }
}

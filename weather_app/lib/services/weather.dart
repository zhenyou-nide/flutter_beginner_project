import 'package:dio/dio.dart';
import 'package:weather_app/models/weather.dart';

class WeatherServices {
  String baseUrl = 'http://api.weatherapi.com/v1';

  String apiKey = '3677bed892474b30b7a122242220806';

  final dio = Dio();

  Future<WeatherModel> getWeather({required String cityName}) async {
    var response = await dio.get(
      '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7',
    );
    Map<String, dynamic> jsonData = response.data;

    WeatherModel weather = WeatherModel.fromJson(jsonData);

    // return weather;
    return weather;
  }
}

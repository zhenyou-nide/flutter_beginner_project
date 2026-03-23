import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/weather.dart';
import 'package:weather_app/stores/weather_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.updateUI});
  final VoidCallback updateUI;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String? cityName;

  void onSubmit() async {
    if (cityName == null) return;
    WeatherServices ws = WeatherServices();
    WeatherModel wm = await ws.getWeather(cityName: cityName!);

    Provider.of<WeatherProvider>(context, listen: false).weatheData = wm;

    Provider.of<WeatherProvider>(context, listen: false).cityName = cityName;

    Navigator.pop(context);

    widget.updateUI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search')),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: TextField(
            onChanged: (value) => {cityName = value},
            onSubmitted: (value) => onSubmit(),

            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: onSubmit,
                icon: Icon(Icons.search),
              ),
              label: Text('Search'),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              border: OutlineInputBorder(),
              hintText: 'enter a city',
            ),
          ),
        ),
      ),
    );
  }
}

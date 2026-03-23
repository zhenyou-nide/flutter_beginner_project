import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/pages/search_page.dart';
import 'package:weather_app/stores/weather_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    WeatherModel? weatherData = Provider.of<WeatherProvider>(
      context,
    ).weatherData;
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather APP'),
        backgroundColor: weatherData?.getThemeColor() ?? Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SearchPage(updateUI: () => {setState(() {})});
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: _buildBody(weatherData),
    );
  }

  Widget _buildBody(WeatherModel? weatherData) {
    String? cityName = Provider.of<WeatherProvider>(context).cityName;
    if (weatherData == null) return Center(child: Text('No Weather'));
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            weatherData.getThemeColor(),
            weatherData.getThemeColor()[100]!,
            weatherData.getThemeColor()[200]!,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 3),
          Text(
            cityName!,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
          Text('Update at ${weatherData.date}'),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(weatherData.getImage()),
              Text(
                weatherData.temp.toString(),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                children: [
                  Text('Min temp ${weatherData.minTemp}'),
                  Text('Max Temp ${weatherData.maxTemp}'),
                ],
              ),
            ],
          ),
          const Spacer(),
          Text(
            weatherData.weatherStateName,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const Spacer(flex: 5),
        ],
      ),
    );
  }
}

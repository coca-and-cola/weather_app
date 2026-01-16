import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/service/weather_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final cityController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherController>();
    return Scaffold(
      appBar: AppBar(title: Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(controller: cityController),
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // get the city
                    final String city = cityController.text.trim();
                    // make the request to get the weather

                    weatherProvider.fetchWeather(city);
                  },
                  child: weatherProvider.isLoading
                      ? const CircularProgressIndicator()
                      : Text("Get Weather "),
                ),
              ),
            ),

            if (weatherProvider.weatherModel != null)
              Text(weatherProvider.weatherModel!.desc),
            Text(weatherProvider.weatherModel!.temperature.toString()),
          ],
        ),
      ),
    );
  }
}

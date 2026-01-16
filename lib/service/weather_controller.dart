import 'package:flutter/material.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/service/weather_service.dart';

class WeatherController extends ChangeNotifier {
  final WeatherService service = WeatherService();
  bool isLoading = false;
  bool isError = false;
  WeatherModel? weatherModel;

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    notifyListeners();
    try {
      weatherModel = await service.getWeather(city);
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      isError = true;
      notifyListeners();
      throw Exception(e.toString());
    }
  }
}

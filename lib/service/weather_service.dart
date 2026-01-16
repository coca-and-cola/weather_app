import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/model/weather_model.dart';

class WeatherService {
  // https://api.openweathermap.org/data/2.5/weather?q={city name}&appid={API key}
  static const String apiKey = "5953ba9dcf1052fc1e2ef0efb0d88641";

  final Map<String, String> requestHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<WeatherModel> getWeather(String city) async {
    final response = await http.get(
      Uri.parse(
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey",
      ),
      headers: requestHeaders,
    );

    if (response.statusCode == 200) {
      final parsedJson = jsonDecode(response.body);

      return WeatherModel.fromMap(parsedJson);
    } else {
      throw Exception("Something has gone wrong");
    }
  }
}

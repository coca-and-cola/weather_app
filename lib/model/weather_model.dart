import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class WeatherModel {
  final double temperature;
  final String desc;
  WeatherModel({required this.temperature, required this.desc});

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    return WeatherModel(
      temperature: map['main']['temp'] as double,
      desc: map['weather'][0]['description'] as String,
    );
  }

  factory WeatherModel.fromJson(String source) =>
      WeatherModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'WeatherModel(temperature: $temperature, desc: $desc)';
}

import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class WeatherModel {
  final String? city;
  final double temperature;
  final String desc;
  WeatherModel({this.city, required this.temperature, required this.desc});

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    return WeatherModel(
      city: map['city'] != null ? map['city'] as String : null,
      temperature: map['main']['temp'] as double,
      desc: map['weather']['description'] as String,
    );
  }

  factory WeatherModel.fromJson(String source) =>
      WeatherModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

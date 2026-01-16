import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/prsentation/screens/home_screen.dart';
import 'package:weather_app/service/weather_controller.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WeatherController(),
      child: const WeatherApp(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

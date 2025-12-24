import 'package:flutter/material.dart';
import '../services/weather.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  final dynamic weatherData;
  const LocationScreen({super.key, required this.weatherData});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  int temperature = 0;
  String cityName = '';
  String weatherIcon = '';
  String description = '';

  @override
  void initState() {
    super.initState();
    updateUI(widget.weatherData);
  }

  void updateUI(dynamic data) {
    setState(() {
      temperature = data['main']['temp'].toInt();
      cityName = data['name'];
      description = data['weather'][0]['description'];
      int condition = data['weather'][0]['id'];
      weatherIcon = WeatherService().getWeatherIcon(condition);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF64B5F6),
              Color(0xFF1E88E5),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🔍 TOP BAR
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.location_on,
                        color: Colors.white, size: 28),
                    IconButton(
                      icon: const Icon(Icons.search,
                          color: Colors.white, size: 28),
                      onPressed: () async {
                        final city = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CityScreen()),
                        );
                        if (city != null) {
                          var data = await WeatherService()
                              .getWeatherByCity(city);
                          updateUI(data);
                        }
                      },
                    ),
                  ],
                ),

                // 🌡️ WEATHER INFO
                Column(
                  children: [
                    Text(
                      cityName,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 16,
                        letterSpacing: 1.2,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      '$weatherIcon',
                      style: const TextStyle(fontSize: 90),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '$temperature°C',
                      style: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                // ℹ️ FOOTER
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Powered by OpenWeatherMap',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

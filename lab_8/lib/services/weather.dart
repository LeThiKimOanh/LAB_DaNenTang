import 'dart:convert';
import 'package:http/http.dart' as http;

const apiKey = 'd81397c048ffb08beb1909311a059522';
const baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

class WeatherService {
  Future<dynamic> getWeatherByLocation(double lat, double lon) async {
    final url = '$baseUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric';

    final response = await http.get(Uri.parse(url));
    print(response.body); // DEBUG

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('API ERROR: ${response.body}');
    }
  }

  Future<dynamic> getWeatherByCity(String city) async {
    final url = '$baseUrl?q=$city&appid=$apiKey&units=metric';

    final response = await http.get(Uri.parse(url));
    print(response.body); // DEBUG

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('API ERROR: ${response.body}');
    }
  }

  String getWeatherIcon(int condition) {
    if (condition < 600) return '🌧️';
    if (condition < 700) return '❄️';
    if (condition < 800) return '🌫️';
    if (condition == 800) return '☀️';
    return '☁️';
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApiService {
  static const String _apiKey = '2803d335597a40798f6151519252312';
  static const String _baseUrl = 'http://api.weatherapi.com/v1';

  /// Get current weather by city name
  Future<Map<String, dynamic>> getCurrentWeather(String city) async {
    final url = Uri.parse(
      '$_baseUrl/current.json?key=$_apiKey&q=$city',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load current weather');
    }
  }

  /// Get 3-day forecast + hourly forecast by city name
  Future<Map<String, dynamic>> getForecast(String city) async {
    final url = Uri.parse(
      '$_baseUrl/forecast.json?key=$_apiKey&q=$city&days=3',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load forecast');
    }
  }

  /// Get weather using GPS (latitude & longitude)
  Future<Map<String, dynamic>> getWeatherByLocation(
      double latitude, double longitude) async {
    final url = Uri.parse(
      '$_baseUrl/forecast.json?key=$_apiKey&q=$latitude,$longitude&days=3',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load location weather');
    }
  }
}

import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../models/forecast_day.dart';
import '../models/forecast_hour.dart';
import '../services/weather_api_service.dart';
import '../services/location_service.dart';


class WeatherProvider extends ChangeNotifier {
  final WeatherApiService _apiService = WeatherApiService();

  Weather? currentWeather;
  List<ForecastDay> forecastDays = [];
  List<ForecastHour> forecastHours = [];

  bool isLoading = false;
  String errorMessage = '';

  /// Load weather by city name
  Future<void> loadWeather(String city) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      // Current weather
      final currentJson = await _apiService.getCurrentWeather(city);
      currentWeather = Weather.fromJson(currentJson);

      // Forecast (3 days + hours)
      final forecastJson = await _apiService.getForecast(city);

      forecastDays = (forecastJson['forecast']['forecastday'] as List)
          .map((day) => ForecastDay.fromJson(day))
          .toList();

      forecastHours = (forecastJson['forecast']['forecastday'][0]['hour']
              as List)
          .map((hour) => ForecastHour.fromJson(hour))
          .toList();
    } catch (e) {
      errorMessage = 'Failed to load weather data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Refresh weather (same city)
  Future<void> refreshWeather(String city) async {
    await loadWeather(city);
  }

  /// Load weather using GPS coordinates
  Future<void> loadWeatherByLocation(
      double latitude, double longitude) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final json =
          await _apiService.getWeatherByLocation(latitude, longitude);

      currentWeather = Weather.fromJson(json);

      forecastDays = (json['forecast']['forecastday'] as List)
          .map((day) => ForecastDay.fromJson(day))
          .toList();

      forecastHours = (json['forecast']['forecastday'][0]['hour'] as List)
          .map((hour) => ForecastHour.fromJson(hour))
          .toList();
    } catch (e) {
      errorMessage = 'Failed to load location weather';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  final LocationService _locationService = LocationService();

Future<void> loadWeatherForCurrentLocation() async {
  try {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    final position = await _locationService.getCurrentLocation();

    await loadWeatherByLocation(
      position.latitude,
      position.longitude,
    );
  } catch (e) {
    errorMessage = 'Failed to get current location';
    isLoading = false;
    notifyListeners();
  }
}

}

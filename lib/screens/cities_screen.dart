import 'package:flutter/material.dart';
import '../services/weather_api_service.dart';
import '../models/weather.dart';
import '../widgets/city_card.dart';
import 'forecast_days_screen.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/app_drawer.dart';


class CitiesScreen extends StatefulWidget {
  const CitiesScreen({super.key});

  @override
  State<CitiesScreen> createState() => _CitiesScreenState();
}

class _CitiesScreenState extends State<CitiesScreen> {
  final WeatherApiService _apiService = WeatherApiService();

  final List<String> _allCities = [
    'London',
    'Paris',
    'Amman',
    'Jerusalem',
    'New York',
    'Tokyo',
  ];

  List<String> _filteredCities = [];
  List<Weather> _citiesWeather = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _filteredCities = List.from(_allCities);
    _loadCitiesWeather();
  }

  Future<void> _loadCitiesWeather() async {
    setState(() {
      _loading = true;
      _citiesWeather.clear();
    });

    for (String city in _filteredCities) {
      try {
        final json = await _apiService.getCurrentWeather(city);
        _citiesWeather.add(Weather.fromJson(json));
      } catch (_) {}
    }

    setState(() => _loading = false);
  }

  void _filterCities(String query) {
    setState(() {
      _filteredCities = _allCities
          .where((city) =>
              city.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
    _loadCitiesWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Cities'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Filter cities',
                border: OutlineInputBorder(),
              ),
              onChanged: _filterCities,
            ),
            const SizedBox(height: 10),
            if (_loading)
              const CircularProgressIndicator(),
            if (!_loading)
              Expanded(
                child: ListView.builder(
                  itemCount: _citiesWeather.length,
                  itemBuilder: (context, index) {
                    return CityCard(
                      weather: _citiesWeather[index],
                      onMoreInfo: () async {
                        final cityName = _citiesWeather[index].cityName;

                        // 🔥 THIS IS THE FIX
                        await context.read<WeatherProvider>().loadWeather(cityName);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForecastDaysScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

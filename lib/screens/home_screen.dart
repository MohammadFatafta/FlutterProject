import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'cities_screen.dart';
import 'forecast_days_screen.dart';
import 'forecast_hours_screen.dart';
import '../widgets/app_drawer.dart';




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _cityController =
      TextEditingController(text: 'London');

  @override
  void initState() {
    super.initState();

    // Load London weather by default
    Future.microtask(() {
      context.read<WeatherProvider>().loadWeather('London');
    });
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
      ),
      /*drawer: Drawer(
      child: ListView(
        children: [
      const DrawerHeader(
        decoration: BoxDecoration(color: Colors.blue),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      'Weather App',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Powered by WeatherAPI',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
      ),
      ListTile(
        leading: const Icon(Icons.home),
        title: const Text('Home'),
        onTap: () {
          Navigator.pop(context);
        },
      ),

      ListTile(
        leading: const Icon(Icons.location_city),
        title: const Text('Cities'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CitiesScreen(),
            ),
          );
        },
      ),

      ListTile(
        leading: const Icon(Icons.my_location),
        title: const Text('Current Location'),
        onTap: () {
          Navigator.pop(context);
          context
              .read<WeatherProvider>()
              .loadWeatherForCurrentLocation();
        },
      ),
      ListTile(
        leading: const Icon(Icons.refresh),
        title: const Text('Refresh Weather'),
        onTap: () {
          Navigator.pop(context);
          context.read<WeatherProvider>().refreshWeather(
                context
                        .read<WeatherProvider>()
                        .currentWeather
                        ?.cityName ??
                    'London',
              );
        },
      ),
    ],
  ),
),*/
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Search city (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (_cityController.text.isNotEmpty) {
                  weatherProvider.loadWeather(_cityController.text);
                }
              },
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            if (weatherProvider.isLoading)
              const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text('Loading weather data...'),
                  ],
                ),
            if (weatherProvider.errorMessage.isNotEmpty)
              Text(
                weatherProvider.errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            if (weatherProvider.currentWeather != null &&
                !weatherProvider.isLoading)
              Column(
                children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                weatherProvider.currentWeather!.cityName,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Image.network(
                                'https:${weatherProvider.currentWeather!.conditionIcon}',
                                width: 90,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '${weatherProvider.currentWeather!.temperature} °C',
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                weatherProvider.currentWeather!.conditionText,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ForecastHoursScreen(),
                            ),
                          );
                        },
                        child: const Text('Hourly Forecast'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>  ForecastDaysScreen(),
                            ),
                          );
                        },
                        child: const Text('3-Day Forecast'),
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

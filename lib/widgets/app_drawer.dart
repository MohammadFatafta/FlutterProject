import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';
import '../screens/home_screen.dart';
import '../screens/cities_screen.dart';
import '../screens/forecast_days_screen.dart';
import '../screens/forecast_hours_screen.dart';


class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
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
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('Cities'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CitiesScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text('Hourly Forecast'),
            onTap: () {
              Navigator.pop(context);

              final provider = context.read<WeatherProvider>();
              if (provider.currentWeather == null) return;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ForecastHoursScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('3-Day Forecast'),
            onTap: () {
              Navigator.pop(context);

              final provider = context.read<WeatherProvider>();
              if (provider.currentWeather == null) return;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ForecastDaysScreen(),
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
              final provider = context.read<WeatherProvider>();
              final city =
                  provider.currentWeather?.cityName ?? 'London';
              provider.refreshWeather(city);
            },
          ),
        ],
      ),
    );
  }
}

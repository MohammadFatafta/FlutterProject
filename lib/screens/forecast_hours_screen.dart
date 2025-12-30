import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/forecast_hour_card.dart';
import '../widgets/app_drawer.dart';


class ForecastHoursScreen extends StatelessWidget {
  const ForecastHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Hourly Forecast'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: provider.forecastHours.length,
                itemBuilder: (context, index) {
                  return ForecastHourCard(
                    hour: provider.forecastHours[index],
                  );
                },
              ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/forecast_day_card.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/app_drawer.dart';



class ForecastDaysScreen extends StatelessWidget {
  const ForecastDaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('3-Day Forecast'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            if (provider.isLoading)
              const CircularProgressIndicator(),

            if (!provider.isLoading)
              Expanded(
                child: ListView.builder(
                  itemCount: provider.forecastDays.length,
                  itemBuilder: (context, index) {
                    return ForecastDayCard(
                      day: provider.forecastDays[index],
                    );
                  },
                ),
              ),

            const SizedBox(height: 10),

            // 🔗 Weather Map Link (simple & acceptable)
            ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text('Open Location Map'),
              onPressed: () async {
                final provider = context.read<WeatherProvider>();
                if (provider.currentWeather == null) return;

                final lat = provider.currentWeather!.latitude;
                final lon = provider.currentWeather!.longitude;

                final Uri url = Uri.parse(
                  'https://www.google.com/maps/search/?api=1&query=$lat,$lon',
                );

                if (await canLaunchUrl(url)) {
                  await launchUrl(
                    url,
                    mode: LaunchMode.externalApplication,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not open map')),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

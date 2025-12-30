import 'package:flutter/material.dart';
import '../models/forecast_day.dart';

class ForecastDayCard extends StatelessWidget {
  final ForecastDay day;

  const ForecastDayCard({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  day.date,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text('Min: ${day.minTemp} °C'),
                Text('Max: ${day.maxTemp} °C'),
                Text(day.conditionText),
                Text(
                      day.date,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
              ],
              
            ),
            Image.network(
              'https:${day.conditionIcon}',
              width: 60,
            ),
          ],
        ),
      ),
    );
  }
}

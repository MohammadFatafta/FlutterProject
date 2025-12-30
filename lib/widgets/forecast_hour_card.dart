import 'package:flutter/material.dart';
import '../models/forecast_hour.dart';

class ForecastHourCard extends StatelessWidget {
  final ForecastHour hour;

  const ForecastHourCard({super.key, required this.hour});

  @override
  Widget build(BuildContext context) {
    return Card(
  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              hour.time.split(' ').last, // shows HH:mm
              style: const TextStyle(fontSize: 16),
            ),
            Row(
              children: [
                Image.network(
                  'https:${hour.conditionIcon}',
                  width: 40,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${hour.temperature} °C'),
                    Text(hour.conditionText),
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

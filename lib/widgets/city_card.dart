import 'package:flutter/material.dart';
import '../models/weather.dart';

class CityCard extends StatelessWidget {
  final Weather weather;
  final VoidCallback onMoreInfo;

  const CityCard({
    super.key,
    required this.weather,
    required this.onMoreInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            weather.cityName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${weather.temperature} °C',
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            weather.conditionText,
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    ),
    Column(
      children: [
        Image.network(
          'https:${weather.conditionIcon}',
          width: 48,
        ),
        const SizedBox(height: 6),
        ElevatedButton(
          onPressed: onMoreInfo,
          child: const Text('More Info'),
        ),
      ],
    ),
  ],
),

      ),
    );
  }
}

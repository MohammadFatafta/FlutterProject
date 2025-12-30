class ForecastHour {
  final String time;
  final double temperature;
  final String conditionText;
  final String conditionIcon;

  ForecastHour({
    required this.time,
    required this.temperature,
    required this.conditionText,
    required this.conditionIcon,
  });

  factory ForecastHour.fromJson(Map<String, dynamic> json) {
    return ForecastHour(
      time: json['time'],
      temperature: json['temp_c'].toDouble(),
      conditionText: json['condition']['text'],
      conditionIcon: json['condition']['icon'],
    );
  }
}

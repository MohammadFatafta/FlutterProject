class ForecastDay {
  final String date;
  final double minTemp;
  final double maxTemp;
  final String conditionText;
  final String conditionIcon;

  ForecastDay({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.conditionText,
    required this.conditionIcon,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      date: json['date'],
      minTemp: json['day']['mintemp_c'].toDouble(),
      maxTemp: json['day']['maxtemp_c'].toDouble(),
      conditionText: json['day']['condition']['text'],
      conditionIcon: json['day']['condition']['icon'],
    );
  }
}


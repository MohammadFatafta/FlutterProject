class Weather {
  final String cityName;
  final double temperature;
  final String conditionText;
  final String conditionIcon;
  final double latitude;
  final double longitude;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.conditionText,
    required this.conditionIcon,
    required this.latitude,
    required this.longitude,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['location']['name'],
      latitude: json['location']['lat'].toDouble(),
      longitude: json['location']['lon'].toDouble(),
      temperature: json['current']['temp_c'].toDouble(),
      conditionText: json['current']['condition']['text'],
      conditionIcon: json['current']['condition']['icon'],
    );
  }
}

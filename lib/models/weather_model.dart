class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final String iconCode;
  final double tempMin;
  final double tempMax;
  final double feelsLike;
  final int humidity;
  final bool isDayTime;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.iconCode,
    required this.tempMin,
    required this.tempMax,
    required this.feelsLike,
    required this.humidity,
    required this.isDayTime,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    bool isDay = json['weather'][0]['icon'].endsWith('d');
    return Weather(
      cityName: json['name'] ?? 'Desconhecido',
      temperature: (json['main']['temp'] ?? 0.0).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      iconCode: json['weather'][0]['icon'] ?? '01d',
      tempMin: (json['main']['temp_min'] ?? 0.0).toDouble(),
      tempMax: (json['main']['temp_max'] ?? 0.0).toDouble(),
      feelsLike: (json['main']['feels_like'] ?? 0.0).toDouble(),
      humidity: json['main']['humidity'] ?? 0,
      isDayTime: isDay,
    );
  }
}
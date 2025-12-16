class WeatherModel {
  final String cityName;
  final DateTime date;
  final double temperature;
  final int humidity;
  final double precipitation;
  final double windSpeed;      // m/s
  final int pressure;           // hPa
  final String weatherIcon;
  final String description;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.temperature,
    required this.humidity,
    required this.precipitation,
    required this.windSpeed,
    required this.pressure,
    required this.weatherIcon,
    required this.description,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? '',
      date: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
        isUtc: true,
      ),
      temperature: (json['main']['temp'] ?? 0).toDouble(),
      humidity: json['main']['humidity'] ?? 0,
      pressure: json['main']['pressure'] ?? 0,
      windSpeed: (json['wind']?['speed'] ?? 0).toDouble(),
      precipitation: (json['rain']?['1h'] ?? 0).toDouble(),
      weatherIcon: json['weather'][0]['icon'] ?? '',
      description: json['weather'][0]['description'] ?? '',
    );
  }
}

class ForecastModel {
  final DateTime date;
  final double tempMin;
  final double tempMax;
  final String weatherIcon;
  final String description;

  ForecastModel({
    required this.date,
    required this.tempMin,
    required this.tempMax,
    required this.weatherIcon,
    required this.description,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      date: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
        isUtc: true,
      ),
      tempMin: (json['main']['temp_min'] ?? 0).toDouble(),
      tempMax: (json['main']['temp_max'] ?? 0).toDouble(),
      weatherIcon: json['weather'][0]['icon'] ?? '',
      description: json['weather'][0]['description'] ?? '',
    );
  }
}

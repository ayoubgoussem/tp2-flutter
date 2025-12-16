import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../models/geocoding_model.dart';
import '../../config/constants.dart';

class WeatherRepository {
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    try {
      final url = AppConfig.currentWeatherUrl(cityName);
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Ville non trouvée');
      } else if (response.statusCode == 401) {
        throw Exception('Clé API invalide ou non activée. Attendez 5-10 minutes après création.');
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Erreur réseau: $e');
    }
  }

  Future<List<ForecastModel>> getForecast(String cityName) async {
    try {
      final url = AppConfig.forecastUrl(cityName);
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List forecasts = data['list'] ?? [];
        
        final Map<String, ForecastModel> dailyForecasts = {};
        
        for (var item in forecasts) {
          final forecast = ForecastModel.fromJson(item);
          final dateKey = '${forecast.date.year}-${forecast.date.month}-${forecast.date.day}';
          
          if (!dailyForecasts.containsKey(dateKey) || 
              forecast.date.hour == 12) {
            dailyForecasts[dateKey] = forecast;
          }
        }
        
        return dailyForecasts.values.take(4).toList();
      } else if (response.statusCode == 404) {
        throw Exception('Ville non trouvée');
      } else {
        throw Exception('Erreur lors de la récupération des prévisions');
      }
    } catch (e) {
      throw Exception('Erreur: $e');
    }
  }

  Future<List<GeocodingResult>> searchCities(String query) async {
    if (query.trim().isEmpty || query.length < 2) {
      return [];
    }

    try {
      final url = AppConfig.geocodingUrl(query);
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data
            .map((json) => GeocodingResult.fromJson(json))
            .take(5)
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}

import 'package:flutter/foundation.dart';
import '../models/weather_model.dart';
import '../repositories/weather_repository.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherRepository _repository = WeatherRepository();

  WeatherModel? _currentWeather;
  List<ForecastModel> _forecast = [];
  bool _isLoading = false;
  String? _errorMessage;

  WeatherModel? get currentWeather => _currentWeather;
  List<ForecastModel> get forecast => _forecast;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasData => _currentWeather != null;

  Future<void> searchWeather(String cityName) async {
    if (cityName.trim().isEmpty) {
      _errorMessage = 'Veuillez entrer un nom de ville';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentWeather = await _repository.getCurrentWeather(cityName);
      
      _forecast = await _repository.getForecast(cityName);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      _currentWeather = null;
      _forecast = [];
      notifyListeners();
    }
  }

  void clearData() {
    _currentWeather = null;
    _forecast = [];
    _errorMessage = null;
    notifyListeners();
  }
}

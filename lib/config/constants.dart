class AppConfig {
  static const String apiKey = 'cd7de528771a98498c7d34a04e98feda';
  
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geoUrl = 'http://api.openweathermap.org/geo/1.0';
  
  static String currentWeatherUrl(String city) =>
      '$baseUrl/weather?q=$city&appid=$apiKey&units=metric&lang=fr';
      
  static String forecastUrl(String city) =>
      '$baseUrl/forecast?q=$city&appid=$apiKey&units=metric&lang=fr';
  
  static String geocodingUrl(String query) =>
      '$geoUrl/direct?q=$query&limit=5&appid=$apiKey';
}

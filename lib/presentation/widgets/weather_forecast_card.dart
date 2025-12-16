import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../data/models/weather_model.dart';

class WeatherForecastCard extends StatelessWidget {
  final List<ForecastModel> forecasts;

  const WeatherForecastCard({super.key, required this.forecasts});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prévisions',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...forecasts.map((forecast) => _buildForecastItem(context, forecast)),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastItem(BuildContext context, ForecastModel forecast) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              _capitalizeFirst(
                DateFormat('EEE d MMM', 'fr_FR').format(forecast.date.toLocal())
              ),
              style: theme.textTheme.bodyLarge,
            ),
          ),
          
          FaIcon(
            _getWeatherIcon(forecast.weatherIcon),
            size: 24,
            color: colorScheme.primary,
          ),
          const SizedBox(width: 16),
          
          Expanded(
            flex: 2,
            child: Text(
              '${forecast.tempMin.toStringAsFixed(0)}° / ${forecast.tempMax.toStringAsFixed(0)}°',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String iconCode) {
    if (iconCode.contains('01')) return FontAwesomeIcons.sun;
    if (iconCode.contains('02')) return FontAwesomeIcons.cloudSun;
    if (iconCode.contains('03')) return FontAwesomeIcons.cloud;
    if (iconCode.contains('04')) return FontAwesomeIcons.cloudMoon;
    if (iconCode.contains('09')) return FontAwesomeIcons.cloudShowersHeavy;
    if (iconCode.contains('10')) return FontAwesomeIcons.cloudRain;
    if (iconCode.contains('11')) return FontAwesomeIcons.cloudBolt;
    if (iconCode.contains('13')) return FontAwesomeIcons.snowflake;
    if (iconCode.contains('50')) return FontAwesomeIcons.smog;
    return FontAwesomeIcons.cloud;
  }

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}

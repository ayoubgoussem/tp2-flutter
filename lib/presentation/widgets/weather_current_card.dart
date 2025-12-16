import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../data/models/weather_model.dart';

class WeatherCurrentCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCurrentCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              weather.cityName,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _capitalizeFirst(
                DateFormat('EEEE d MMMM y', 'fr_FR').format(weather.date.toLocal())
              ),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 24),
            
            FaIcon(
              _getWeatherIcon(weather.weatherIcon),
              size: 80,
              color: colorScheme.primary,
            ),
            const SizedBox(height: 16),
            
            Text(
              weather.description,
              style: theme.textTheme.titleMedium?.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 24),
            
            Text(
              '${weather.temperature.toStringAsFixed(1)}°C',
              style: theme.textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildInfoItem(
                  context,
                  FontAwesomeIcons.droplet,
                  'Humidité',
                  '${weather.humidity}%',
                ),
                _buildInfoItem(
                  context,
                  FontAwesomeIcons.cloudRain,
                  'Précipitation',
                  '${weather.precipitation.toStringAsFixed(1)} mm',
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildInfoItem(
                  context,
                  FontAwesomeIcons.wind,
                  'Vent',
                  '${weather.windSpeed.toStringAsFixed(1)} m/s',
                ),
                _buildInfoItem(
                  context,
                  FontAwesomeIcons.gaugeHigh,
                  'Pression',
                  '${weather.pressure} hPa',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Column(
      children: [
        FaIcon(icon, size: 24, color: theme.colorScheme.secondary),
        const SizedBox(height: 8),
        Text(label, style: theme.textTheme.bodySmall),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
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

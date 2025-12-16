import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import '../../data/providers/weather_provider.dart';
import '../../data/repositories/weather_repository.dart';
import '../../data/models/geocoding_model.dart';
import '../widgets/weather_current_card.dart';
import '../widgets/weather_forecast_card.dart';
import '../animations/weather_animations.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  final WeatherRepository _repository = WeatherRepository();

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('fr_FR', null);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Météo'),
          elevation: 2,
        ),
        body: Consumer<WeatherProvider>(
          builder: (context, weatherProvider, _) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSearchSection(context, weatherProvider),
                    const SizedBox(height: 24),

                    if (weatherProvider.errorMessage != null)
                      _buildErrorMessage(weatherProvider.errorMessage!),

                    if (weatherProvider.isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),

                    if (weatherProvider.hasData && !weatherProvider.isLoading)
                      FadeInAnimation(
                        duration: const Duration(milliseconds: 600),
                        child: WeatherCurrentCard(
                          weather: weatherProvider.currentWeather!,
                        ),
                      ),

                    const SizedBox(height: 16),

                    if (weatherProvider.forecast.isNotEmpty &&
                        !weatherProvider.isLoading)
                      FadeInAnimation(
                        duration: const Duration(milliseconds: 600),
                        delay: const Duration(milliseconds: 200),
                        child: WeatherForecastCard(
                          forecasts: weatherProvider.forecast,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context, WeatherProvider provider) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rechercher une ville',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Autocomplete<GeocodingResult>(
                    optionsBuilder: (TextEditingValue textEditingValue) async {
                      if (textEditingValue.text.isEmpty || textEditingValue.text.length < 2) {
                        return const Iterable<GeocodingResult>.empty();
                      }
                      
                      try {
                        return await _repository.searchCities(textEditingValue.text);
                      } catch (e) {
                        return const Iterable<GeocodingResult>.empty();
                      }
                    },
                    displayStringForOption: (GeocodingResult option) => option.displayName,
                    onSelected: (GeocodingResult selection) {
                      _cityController.text = selection.name;
                      _searchWeather(provider);
                    },
                    fieldViewBuilder: (
                      BuildContext context,
                      TextEditingController fieldTextEditingController,
                      FocusNode fieldFocusNode,
                      VoidCallback onFieldSubmitted,
                    ) {
                      return TextField(
                        controller: fieldTextEditingController,
                        focusNode: fieldFocusNode,
                        decoration: const InputDecoration(
                          hintText: 'Ex: Paris, London, New York',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.location_city),
                        ),
                        onSubmitted: (_) {
                          _cityController.text = fieldTextEditingController.text;
                          _searchWeather(provider);
                        },
                      );
                    },
                    optionsViewBuilder: (
                      BuildContext context,
                      AutocompleteOnSelected<GeocodingResult> onSelected,
                      Iterable<GeocodingResult> options,
                    ) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          elevation: 4.0,
                          borderRadius: BorderRadius.circular(12),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 200, maxWidth: 400),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemCount: options.length,
                              itemBuilder: (BuildContext context, int index) {
                                final GeocodingResult option = options.elementAt(index);
                                return InkWell(
                                  onTap: () {
                                    onSelected(option);
                                  },
                                  child: ListTile(
                                    leading: const Icon(Icons.location_on, size: 20),
                                    title: Text(option.name),
                                    subtitle: Text(
                                      option.state != null 
                                          ? '${option.state}, ${option.country}'
                                          : option.country,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => _searchWeather(provider),
                  icon: const Icon(Icons.search),
                  label: const Text('Rechercher'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorMessage(String message) {
    return Card(
      color: Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red.shade700),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: Colors.red.shade900),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _searchWeather(WeatherProvider provider) {
    final city = _cityController.text.trim();
    if (city.isNotEmpty) {
      provider.searchWeather(city);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/utils/icon_mapper.dart';
import 'package:weather_app/widgets/weather_details_row.dart';

class WeatherHomePage extends StatefulWidget {
  final Function(bool isDarkMode) toggleTheme;

  const WeatherHomePage({super.key, required this.toggleTheme});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();

  Future<Weather>? _weatherData;
  String _currentCity = 'New York';

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetchWeatherData() {
    setState(() {
      _weatherData = _weatherService.fetchWeather(_currentCity);
    });
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Buscar Cidade'),
          content: TextField(
            controller: _searchController,
            autofocus: true,
            decoration:
                const InputDecoration(hintText: 'Digite o nome da cidade...'),
            onSubmitted: (_) => _performSearch(),
          ),
          actions: [
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () {
                 _searchController.clear();
                 Navigator.pop(context);
              }
            ),
            TextButton(
              onPressed: _performSearch,
              child: const Text('Buscar'),
            ),
          ],
        );
      },
    );
  }

  void _performSearch() {
    if (_searchController.text.isNotEmpty) {
      setState(() {
        _currentCity = _searchController.text;
        _fetchWeatherData();
        _searchController.clear();
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: FutureBuilder<Weather>(
            future: _weatherData,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
                      const SizedBox(height: 16),
                      Text(
                        'Erro: ${snapshot.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 17),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _fetchWeatherData,
                        child: const Text('Tentar Novamente'),
                      )
                    ],
                  ),
                );
              }

              if (snapshot.hasData) {
                final weather = snapshot.data!;
                final isDarkMode = Theme.of(context).brightness == Brightness.dark;
                final primaryTextColor = isDarkMode ? Colors.white : Colors.black;
                // ignore: deprecated_member_use
                final secondaryTextColor = primaryTextColor.withOpacity(0.7);
                final iconColor = primaryTextColor;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Icon(Icons.search, color: iconColor),
                          onPressed: _showSearchDialog,
                        ),
                        IconButton(
                           icon: Icon(
                            isDarkMode ? Icons.nightlight_round : Icons.wb_sunny_rounded,
                            color: iconColor
                           ),
                           onPressed: () => widget.toggleTheme(isDarkMode),
                        ),
                      ],
                    ),
                    const Spacer(flex: 2),
                    Icon(Icons.location_on, size: 20, color: secondaryTextColor),
                    const SizedBox(height: 8),
                    Text(
                      weather.cityName,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: primaryTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    Lottie.asset(
                      getWeatherAnimation(weather.iconCode),
                      width: 180,
                      height: 180,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 30),
                    Text(
                      '${weather.temperature.toStringAsFixed(0)}°C',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: primaryTextColor,
                      ),
                    ),
                    Text(
                      weather.description[0].toUpperCase() + weather.description.substring(1),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: secondaryTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(flex: 3),
                    WeatherDetailsRow(weather: weather),
                     const SizedBox(height: 20),
                  ],
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherDetailsRow extends StatelessWidget {
  final Weather weather;

  const WeatherDetailsRow({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildDetailColumn('Min', '${weather.tempMin.toStringAsFixed(0)}°C', textColor),
        _buildDetailColumn('Max', '${weather.tempMax.toStringAsFixed(0)}°C', textColor),
        _buildDetailColumn('Sensação', '${weather.feelsLike.toStringAsFixed(0)}°C', textColor),
        _buildDetailColumn('Umidade', '${weather.humidity}%', textColor),
      ],
    );
  }

  Widget _buildDetailColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            // ignore: deprecated_member_use
            color: color.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}
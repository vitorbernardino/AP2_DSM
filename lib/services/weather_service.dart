import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final String _apiKey = '4c040079b1fa6403b7521dd7b74ac7f3';
  final String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Weather> fetchWeather(String cityName) async {
    final url =
        '$_baseUrl?q=$cityName&appid=$_apiKey&units=metric&lang=pt_br';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return Weather.fromJson(json.decode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('Cidade não encontrada.');
      } else if (response.statusCode == 401) {
        throw Exception('Chave de API inválida.');
      } else {
        throw Exception('Falha ao carregar dados. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro ao conectar ao serviço de clima.');
    }
  }
}
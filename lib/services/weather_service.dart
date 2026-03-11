import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final dio = Dio();

  Future<WeatherModel> getWeather(String city) async {
    final response = await dio.get(
      'https://api.openweathermap.org/data/2.5/weather',
      queryParameters: {
        'q': city,
        'appid': '487013414ea339e5467b82d4da179973',
        'units': 'metric',
      },
    );
    return WeatherModel.fromJson(response.data);
  }
}

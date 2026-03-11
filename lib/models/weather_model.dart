import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_model.freezed.dart';

@freezed
abstract class WeatherModel with _$WeatherModel {
  // ← abstract is CORRECT
  const factory WeatherModel({
    required String cityName,
    required double temp,
    required int humidity,
    required String description,
    required double windSpeed,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temp: (json['main']['temp']).toDouble(),
      humidity: json['main']['humidity'],
      description: json['weather'][0]['description'],
      windSpeed: (json['wind']['speed']).toDouble(),
    );
  }
}

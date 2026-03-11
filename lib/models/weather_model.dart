class WeatherModel {
  final String cityName;
  final double temp;
  final int humidity;
  final String description;
  final double windSpeed;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.humidity,
    required this.description,
    required this.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temp: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      description: json['weather'][0]['description'],
      windSpeed: json['wind']['speed'].toDouble(),
    );
  }
}

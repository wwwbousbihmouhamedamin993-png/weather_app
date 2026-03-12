import 'dart:developer' as consol;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AppView(),
    );
  }
}

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final textC = TextEditingController();
  final weather = WeatherService();
  WeatherModel? weatherModel;
  bool isLoading = false;
  List<String> favourites = [];

  @override
  void initState() {
    loadFavourites();
    super.initState();
  }

  void loadFavourites() async {
    final pref = await SharedPreferences.getInstance();
    setState(() {
      favourites = pref.getStringList('favourites') ?? [];
    });
  }

  void fetchWeather() async {
    if (textC.text.isEmpty) return;
    setState(() => isLoading = true);
    try {
      var data = await weather.getWeather(textC.text);
      setState(() {
        weatherModel = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      consol.log('Error: $e');
    }
  }

  @override
  void dispose() {
    textC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Column(
        children: [
          TextField(
            controller: textC,
            decoration: const InputDecoration(hintText: 'Add city name'),
          ),
          ElevatedButton(
            onPressed: fetchWeather,
            child: const Text('Get Weather'),
          ),
          const SizedBox(height: 20),
          if (isLoading)
            const CircularProgressIndicator()
          else if (weatherModel != null)
            Column(
              children: [
                Text(
                  weatherModel!.cityName,
                  style: TextStyle(fontSize: 32),
                ),
                Text(
                  ' ${weatherModel!.temp} C ',
                  style: TextStyle(fontSize: 62),
                ),
                Text(
                  weatherModel!.description,
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ElevatedButton.icon(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              List<String> favourite = prefs.getStringList('favourites') ?? [];
              if (!favourite.contains(weatherModel!.cityName)) {
                favourite.add(weatherModel!.cityName);
                await prefs.setStringList('favourites', favourite);
                loadFavourites();
              }
            },
            label: Icon(Icons.favorite),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(favourites[index]),
                  onTap: () {
                    textC.text = favourites[index];
                    fetchWeather();
                  },
                  trailing: IconButton(
                    onPressed: () async {
                      final preff = await SharedPreferences.getInstance();
                      favourites.remove(favourites[index]);
                      preff.setStringList('favourites', favourites);
                      loadFavourites();
                    },
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

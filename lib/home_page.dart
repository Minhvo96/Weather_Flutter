import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'weather_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  final _service = WeatherService();
  Weather? _weather;
  bool _loading = false;

  void _getWeather() async {
    setState(() => _loading = true);
    try {
      final data = await _service.fetchWeather(_controller.text);
      setState(() {
        _weather = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Enter city name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _getWeather,
              child: const Text("Get Weather"),
            ),
            const SizedBox(height: 24),
            if (_loading) const CircularProgressIndicator(),
            if (_weather != null && !_loading)
              Column(
                children: [
                  Text("City: ${_weather!.city}",
                      style: const TextStyle(fontSize: 20)),
                  Text("Temp: ${_weather!.temp}°C",
                      style: const TextStyle(fontSize: 20)),
                  Text("Condition: ${_weather!.description}",
                      style: const TextStyle(fontSize: 20)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

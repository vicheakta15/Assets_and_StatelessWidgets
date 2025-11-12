import 'package:flutter/material.dart';

class Ex4 extends StatelessWidget {
  const Ex4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            
            Container(
              width: double.infinity,
              color: Colors.lightBlue[200],
              padding: const EdgeInsets.all(20),
              child: const Row(
                children: [
                  Icon(Icons.menu, color: Colors.white, size: 24),
                ],
              ),
            ),
            
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.grey[300],
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        
                        WeatherBox(
                          color: const Color.fromARGB(255, 190, 73, 211),
                          cityName: "PhnomPenh",
                          minTemp: "Min 10.0°C",
                          maxTemp: "Max 30.0°C",
                          currentTemp: "12.2°C",
                          imagePath: 'assets/ex4/cloudy.png',
                        ),
                        const SizedBox(height: 20),
                       
                        WeatherBox(
                          color: const Color.fromARGB(255, 85, 227, 212),
                          cityName: "Paris",
                          minTemp: "Min 10.0°C",
                          maxTemp: "Max 40.0°C",
                          currentTemp: "22.2°C",
                          imagePath: 'assets/ex4/sunnyCloudy.png',
                        ),
                        const SizedBox(height: 20),
                        
                        WeatherBox(
                          color: const Color.fromARGB(255, 223, 13, 79),
                          cityName: "Rome",
                          minTemp: "Min 10.0°C",
                          maxTemp: "Max 40.0°C",
                          currentTemp: "45.2°C",
                          imagePath: 'assets/ex4/sunny.png',
                        ),
                        const SizedBox(height: 20),
                       
                        WeatherBox(
                          color: const Color.fromARGB(255, 252, 157, 15),
                          cityName: "Toulouse",
                          minTemp: "Min 10.0°C",
                          maxTemp: "Max 40.0°C",
                          currentTemp: "45.2°C",
                          imagePath: 'assets/ex4/veryCloudy.png',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherBox extends StatelessWidget {
  final Color color;
  final String cityName;
  final String minTemp;
  final String maxTemp;
  final String currentTemp;
  final String imagePath;

  const WeatherBox({
    super.key,
    required this.color,
    required this.cityName,
    required this.minTemp,
    required this.maxTemp,
    required this.currentTemp,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin:
          const EdgeInsetsDirectional.symmetric(horizontal: 0, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            
            ClipOval(
              child: Container(
                color: Colors.white,
                child: Image.asset(
                  imagePath,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cityName,
                    style: const TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.none,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    minTemp,
                    style: const TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.none,
                        fontSize: 14),
                  ),
                  Text(
                    maxTemp,
                    style: const TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.none,
                        fontSize: 14),
                  ),
                ],
              ),
            ),
            
            Text(
              currentTemp,
              style: const TextStyle(
                  color: Colors.white,
                  decoration: TextDecoration.none,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
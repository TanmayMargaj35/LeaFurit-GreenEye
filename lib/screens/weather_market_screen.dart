import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeatherMarketScreen extends StatefulWidget {
  const WeatherMarketScreen({super.key});

  @override
  State<WeatherMarketScreen> createState() => _WeatherMarketScreenState();
}

class _WeatherMarketScreenState extends State<WeatherMarketScreen> {
  final List<Map<String, dynamic>> _weatherForecast = [
    {'day': 'Today', 'temp': 28, 'condition': 'Sunny', 'icon': '☀️', 'humidity': 65},
    {'day': 'Tomorrow', 'temp': 26, 'condition': 'Cloudy', 'icon': '☁️', 'humidity': 70},
    {'day': 'Wednesday', 'temp': 24, 'condition': 'Rainy', 'icon': '🌧️', 'humidity': 85},
    {'day': 'Thursday', 'temp': 27, 'condition': 'Partly Cloudy', 'icon': '⛅', 'humidity': 68},
    {'day': 'Friday', 'temp': 29, 'condition': 'Sunny', 'icon': '☀️', 'humidity': 60},
  ];

  final List<Map<String, dynamic>> _marketPrices = [
    {'crop': 'Tomato', 'price': 45.0, 'unit': 'kg', 'change': 5.2, 'market': 'Local Mandi'},
    {'crop': 'Potato', 'price': 30.0, 'unit': 'kg', 'change': -2.1, 'market': 'Wholesale'},
    {'crop': 'Onion', 'price': 38.0, 'unit': 'kg', 'change': 8.5, 'market': 'Local Mandi'},
    {'crop': 'Rice', 'price': 52.0, 'unit': 'kg', 'change': 1.2, 'market': 'Government'},
    {'crop': 'Wheat', 'price': 28.0, 'unit': 'kg', 'change': -0.8, 'market': 'Government'},
    {'crop': 'Cotton', 'price': 95.0, 'unit': 'kg', 'change': 3.5, 'market': 'Wholesale'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text('Weather & Market'),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Weather Forecast',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                Text(
                  DateFormat('MMM dd').format(DateTime.now()),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _weatherForecast.length,
                itemBuilder: (context, index) {
                  final weather = _weatherForecast[index];
                  return _buildWeatherCard(weather);
                },
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.wb_sunny, color: Colors.orange.shade700, size: 30),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weather Alert',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Light rain expected on Wednesday. Good for irrigation, but protect sensitive crops.',
                          style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Market Prices',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Updated: ${DateFormat('dd MMM, HH:mm').format(DateTime.now())}',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 15),
            ..._marketPrices.map((price) => _buildPriceCard(price)),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCard(Map<String, dynamic> weather) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weather['day'],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            weather['icon'],
            style: const TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 10),
          Text(
            '${weather['temp']}°C',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2196F3),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            weather['condition'],
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.water_drop, size: 12, color: Color(0xFF2196F3)),
              const SizedBox(width: 3),
              Text(
                '${weather['humidity']}%',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF666666),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceCard(Map<String, dynamic> price) {
    final isPositive = price['change'] >= 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.grass,
              color: Color(0xFF4CAF50),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  price['crop'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  price['market'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF999999),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${price['price'].toStringAsFixed(0)}/${price['unit']}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 3),
              Row(
                children: [
                  Icon(
                    isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 12,
                    color: isPositive ? Colors.green : Colors.red,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    '${price['change'].abs().toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 11,
                      color: isPositive ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

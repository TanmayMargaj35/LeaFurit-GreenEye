import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/disease_scanner_screen.dart';
import 'screens/weather_market_screen.dart';
import 'screens/govt_schemes_screen.dart';
import 'screens/offline_support_screen.dart';
import 'screens/analytics_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/profile_screen.dart';
import 'services/storage_service.dart';
import 'services/model_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await StorageService().init();
  
  try {
    await ModelService().loadModel();
  } catch (e) {
    print('Warning: Could not load AI model: $e');
  }
  
  runApp(const LeaFruitGreenEyeApp());
}

class LeaFruitGreenEyeApp extends StatelessWidget {
  const LeaFruitGreenEyeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LeaFruit GreenEye',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
      routes: {
        '/disease-scanner': (context) => const DiseaseScannerScreen(),
        '/weather-market': (context) => const WeatherMarketScreen(),
        '/govt-schemes': (context) => const GovtSchemesScreen(),
        '/offline-support': (context) => const OfflineSupportScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedNavIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const AnalyticsScreen(),
    const ReportsScreen(),
    const ProfileScreen(),
  ];

  void _onNavTap(int index) {
    setState(() {
      _selectedNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      body: SafeArea(
        child: _screens[_selectedNavIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.15),
              blurRadius: 30,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedNavIndex,
          onTap: _onNavTap,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF4CAF50),
          unselectedItemColor: const Color(0xFF666666),
          backgroundColor: Colors.white,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Text('🏠', style: TextStyle(fontSize: 24)),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Text('📊', style: TextStyle(fontSize: 24)),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Text('📋', style: TextStyle(fontSize: 24)),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Text('👤', style: TextStyle(fontSize: 24)),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

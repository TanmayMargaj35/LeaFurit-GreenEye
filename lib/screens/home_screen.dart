import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/scan_history.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storage = StorageService();
  List<ScanHistory> _recentScans = [];

  @override
  void initState() {
    super.initState();
    _loadRecentScans();
  }

  void _loadRecentScans() {
    setState(() {
      _recentScans = _storage.getScanHistory().take(5).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LeaFruit GreenEye',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Your AI-powered plant health companion',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            children: [
              _buildFeatureCard(
                icon: '🔍',
                title: 'Scan Disease',
                subtitle: 'AI-powered detection',
                color: const Color(0xFF4CAF50),
                onTap: () => Navigator.pushNamed(context, '/disease-scanner').then((_) => _loadRecentScans()),
              ),
              _buildFeatureCard(
                icon: '🌤️',
                title: 'Weather',
                subtitle: 'Forecast & alerts',
                color: const Color(0xFF2196F3),
                onTap: () => Navigator.pushNamed(context, '/weather-market'),
              ),
              _buildFeatureCard(
                icon: '📜',
                title: 'Govt Schemes',
                subtitle: 'Subsidies & support',
                color: const Color(0xFFFF9800),
                onTap: () => Navigator.pushNamed(context, '/govt-schemes'),
              ),
              _buildFeatureCard(
                icon: '📡',
                title: 'Offline Mode',
                subtitle: 'Works without internet',
                color: const Color(0xFF9C27B0),
                onTap: () => Navigator.pushNamed(context, '/offline-support'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'Recent Scans',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 15),
          _recentScans.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(30),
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
                  child: const Center(
                    child: Column(
                      children: [
                        Icon(Icons.inbox, size: 60, color: Color(0xFF4CAF50)),
                        SizedBox(height: 10),
                        Text(
                          'No scans yet',
                          style: TextStyle(fontSize: 16, color: Color(0xFF666666)),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Start scanning plants to see results here',
                          style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: _recentScans.map((scan) => _buildScanCard(scan)).toList(),
                ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 30,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF666666),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanCard(ScanHistory scan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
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
              color: _getSeverityColor(scan.severity).withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.local_florist,
              color: _getSeverityColor(scan.severity),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scan.diseaseName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _getSeverityColor(scan.severity),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        scan.severity,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      DateFormat('MMM dd, yyyy').format(scan.scannedAt),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF999999),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            '${(scan.confidence * 100).toStringAsFixed(0)}%',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4CAF50),
            ),
          ),
        ],
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'severe':
        return Colors.red;
      case 'moderate':
        return Colors.orange;
      case 'mild':
        return Colors.yellow.shade700;
      case 'healthy':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

import 'package:flutter/material.dart';

class GovtSchemesScreen extends StatelessWidget {
  const GovtSchemesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schemes = [
      {
        'title': 'PM-KISAN',
        'description': 'Direct income support of ₹6000/year to small and marginal farmers',
        'eligibility': 'Farmers with landholding up to 2 hectares',
        'benefits': '₹2000 every 4 months in 3 installments',
        'icon': Icons.account_balance_wallet,
        'color': Colors.green,
      },
      {
        'title': 'Pradhan Mantri Fasal Bima Yojana',
        'description': 'Crop insurance scheme providing financial support in case of crop failure',
        'eligibility': 'All farmers including sharecroppers and tenant farmers',
        'benefits': 'Premium subsidy up to 90% for small farmers',
        'icon': Icons.security,
        'color': Colors.blue,
      },
      {
        'title': 'Soil Health Card Scheme',
        'description': 'Provides soil health cards to farmers for nutrient management',
        'eligibility': 'All farmers across India',
        'benefits': 'Free soil testing and customized fertilizer recommendations',
        'icon': Icons.landscape,
        'color': Colors.brown,
      },
      {
        'title': 'National Agriculture Market (e-NAM)',
        'description': 'Pan-India electronic trading portal for agricultural commodities',
        'eligibility': 'All registered farmers',
        'benefits': 'Better price discovery and transparent auction process',
        'icon': Icons.shopping_cart,
        'color': Colors.orange,
      },
      {
        'title': 'Kisan Credit Card (KCC)',
        'description': 'Credit support for farmers agriculture and allied activities',
        'eligibility': 'All farmers with cultivable land',
        'benefits': 'Credit up to ₹3 lakh at 4% interest rate with timely repayment',
        'icon': Icons.credit_card,
        'color': Colors.purple,
      },
      {
        'title': 'Paramparagat Krishi Vikas Yojana',
        'description': 'Promotion of organic farming and soil health management',
        'eligibility': 'Farmers willing to adopt organic farming',
        'benefits': '₹50,000/hectare over 3 years including certification',
        'icon': Icons.eco,
        'color': Colors.teal,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text('Government Schemes'),
        backgroundColor: const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Available Schemes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Government support programs for farmers',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 20),
            ...schemes.map((scheme) => _buildSchemeCard(
                  context,
                  scheme['title'] as String,
                  scheme['description'] as String,
                  scheme['eligibility'] as String,
                  scheme['benefits'] as String,
                  scheme['icon'] as IconData,
                  scheme['color'] as Color,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSchemeCard(
    BuildContext context,
    String title,
    String description,
    String eligibility,
    String benefits,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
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
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF666666),
              ),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle, size: 18, color: color),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Eligibility',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              eligibility,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.stars, size: 18, color: color),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Benefits',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              benefits,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF666666),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening details for $title'),
                          backgroundColor: color,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text('Apply Now'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

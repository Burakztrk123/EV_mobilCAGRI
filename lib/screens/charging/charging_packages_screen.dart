import 'package:flutter/material.dart';
import 'payment_screen.dart';

class ChargingPackagesScreen extends StatefulWidget {
  const ChargingPackagesScreen({super.key});

  @override
  State<ChargingPackagesScreen> createState() => _ChargingPackagesScreenState();
}

class _ChargingPackagesScreenState extends State<ChargingPackagesScreen> {
  int? _selectedPackageIndex;

  final List<ChargingPackage> _packages = [
    ChargingPackage(
      id: '15kwh',
      title: 'Temel Paket',
      capacity: '15 kWh',
      price: 300,
      description: 'Günlük kullanım için ideal',
      estimatedRange: '80-100 km',
      chargingTime: '30-45 dakika',
      color: Colors.blue,
    ),
    ChargingPackage(
      id: '30kwh',
      title: 'Standart Paket',
      capacity: '30 kWh',
      price: 500,
      description: 'Şehir içi seyahatler için',
      estimatedRange: '160-200 km',
      chargingTime: '60-75 dakika',
      color: Colors.green,
      isPopular: true,
    ),
    ChargingPackage(
      id: '45kwh',
      title: 'Premium Paket',
      capacity: '45 kWh',
      price: 750,
      description: 'Uzun mesafe seyahatler için',
      estimatedRange: '240-300 km',
      chargingTime: '90-105 dakika',
      color: Colors.orange,
    ),
    ChargingPackage(
      id: '60kwh',
      title: 'Maksimum Paket',
      capacity: '60 kWh',
      price: 1000,
      description: 'Tam kapasite şarj',
      estimatedRange: '320-400 km',
      chargingTime: '120-135 dakika',
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Şarj Paketleri'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Bilgi paneli
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF2E7D32),
                  const Color(0xFF4CAF50),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Şarj Paketi Seçin',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'İhtiyacınıza uygun şarj paketini seçin',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.white70, size: 16),
                    const SizedBox(width: 8),
                    const Text(
                      'En yakın mobil şarj aracı: 2 km',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Paket listesi
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _packages.length,
              itemBuilder: (context, index) {
                final package = _packages[index];
                final isSelected = _selectedPackageIndex == index;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Card(
                    elevation: isSelected ? 8 : 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: isSelected ? const Color(0xFF2E7D32) : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedPackageIndex = index;
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: package.color.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        Icons.electric_bolt,
                                        color: package.color,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            package.title,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            package.capacity,
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: package.color,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${package.price} ₺',
                                          style: const TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2E7D32),
                                          ),
                                        ),
                                        if (isSelected)
                                          const Icon(
                                            Icons.check_circle,
                                            color: Color(0xFF2E7D32),
                                            size: 24,
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  package.description,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildInfoItem(
                                        Icons.speed,
                                        'Menzil',
                                        package.estimatedRange,
                                      ),
                                    ),
                                    Expanded(
                                      child: _buildInfoItem(
                                        Icons.access_time,
                                        'Süre',
                                        package.chargingTime,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (package.isPopular)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2E7D32),
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(16),
                                    bottomLeft: Radius.circular(16),
                                  ),
                                ),
                                child: const Text(
                                  'Popüler',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Alt panel - Devam butonu
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                if (_selectedPackageIndex != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Seçilen Paket:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${_packages[_selectedPackageIndex!].price} ₺',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectedPackageIndex != null
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentScreen(
                                  package: _packages[_selectedPackageIndex!],
                                ),
                              ),
                            );
                          }
                        : null,
                    child: const Text(
                      'Ödemeye Geç',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ChargingPackage {
  final String id;
  final String title;
  final String capacity;
  final int price;
  final String description;
  final String estimatedRange;
  final String chargingTime;
  final Color color;
  final bool isPopular;

  ChargingPackage({
    required this.id,
    required this.title,
    required this.capacity,
    required this.price,
    required this.description,
    required this.estimatedRange,
    required this.chargingTime,
    required this.color,
    this.isPopular = false,
  });
}

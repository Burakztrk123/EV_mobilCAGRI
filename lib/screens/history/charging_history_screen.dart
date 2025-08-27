import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChargingHistoryScreen extends StatefulWidget {
  const ChargingHistoryScreen({super.key});

  @override
  State<ChargingHistoryScreen> createState() => _ChargingHistoryScreenState();
}

class _ChargingHistoryScreenState extends State<ChargingHistoryScreen> {
  final List<ChargingHistory> _history = [
    ChargingHistory(
      id: '1',
      date: DateTime.now().subtract(const Duration(days: 2)),
      package: 'Standart Paket',
      capacity: '30 kWh',
      price: 500,
      location: 'Beşiktaş, İstanbul',
      driverName: 'Mehmet Yılmaz',
      vehiclePlate: '34 EV 2023',
      status: ChargingStatus.completed,
    ),
    ChargingHistory(
      id: '2',
      date: DateTime.now().subtract(const Duration(days: 5)),
      package: 'Temel Paket',
      capacity: '15 kWh',
      price: 300,
      location: 'Kadıköy, İstanbul',
      driverName: 'Ali Demir',
      vehiclePlate: '34 EV 1234',
      status: ChargingStatus.completed,
    ),
    ChargingHistory(
      id: '3',
      date: DateTime.now().subtract(const Duration(days: 8)),
      package: 'Premium Paket',
      capacity: '45 kWh',
      price: 750,
      location: 'Şişli, İstanbul',
      driverName: 'Fatma Kaya',
      vehiclePlate: '34 EV 5678',
      status: ChargingStatus.completed,
    ),
    ChargingHistory(
      id: '4',
      date: DateTime.now().subtract(const Duration(days: 12)),
      package: 'Standart Paket',
      capacity: '30 kWh',
      price: 500,
      location: 'Üsküdar, İstanbul',
      driverName: 'Ahmet Özkan',
      vehiclePlate: '34 EV 9012',
      status: ChargingStatus.cancelled,
    ),
    ChargingHistory(
      id: '5',
      date: DateTime.now().subtract(const Duration(days: 15)),
      package: 'Maksimum Paket',
      capacity: '60 kWh',
      price: 1000,
      location: 'Bakırköy, İstanbul',
      driverName: 'Zeynep Şen',
      vehiclePlate: '34 EV 3456',
      status: ChargingStatus.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Şarj Geçmişi',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_history.where((h) => h.status == ChargingStatus.completed).length} tamamlanan şarj',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                // İstatistikler
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Toplam Harcama',
                        '${_history.where((h) => h.status == ChargingStatus.completed).fold(0, (sum, h) => sum + h.price)} ₺',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildStatCard(
                        'Bu Ay',
                        '${_history.where((h) => h.status == ChargingStatus.completed && h.date.month == DateTime.now().month).length} şarj',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Filtre butonları
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: _buildFilterChip('Tümü', true),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterChip('Tamamlanan', false),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterChip('İptal Edilen', false),
                ),
              ],
            ),
          ),
          // Geçmiş listesi
          Expanded(
            child: _history.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _history.length,
                    itemBuilder: (context, index) {
                      final history = _history[index];
                      return _buildHistoryCard(history);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey.shade600,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildHistoryCard(ChargingHistory history) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst satır - Tarih ve durum
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('dd MMM yyyy, HH:mm').format(history.date),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(history.status).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getStatusText(history.status),
                      style: TextStyle(
                        color: _getStatusColor(history.status),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Paket bilgisi
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.electric_bolt,
                      color: Color(0xFF2E7D32),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          history.package,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          history.capacity,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF2E7D32),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${history.price} ₺',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Konum ve şoför bilgisi
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      history.location,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    Icons.person,
                    size: 16,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${history.driverName} - ${history.vehiclePlate}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Alt butonlar
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showInvoice(history);
                      },
                      icon: const Icon(Icons.receipt, size: 16),
                      label: const Text('Fatura'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF2E7D32),
                        side: const BorderSide(color: Color(0xFF2E7D32)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _repeatOrder(history);
                      },
                      icon: const Icon(Icons.refresh, size: 16),
                      label: const Text('Tekrarla'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF2E7D32),
                        side: const BorderSide(color: Color(0xFF2E7D32)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              Icons.history,
              size: 50,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Henüz şarj geçmişiniz yok',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'İlk şarjınızı yapmak için ana sayfaya gidin',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ChargingStatus status) {
    switch (status) {
      case ChargingStatus.completed:
        return Colors.green;
      case ChargingStatus.cancelled:
        return Colors.red;
      case ChargingStatus.inProgress:
        return Colors.orange;
    }
  }

  String _getStatusText(ChargingStatus status) {
    switch (status) {
      case ChargingStatus.completed:
        return 'Tamamlandı';
      case ChargingStatus.cancelled:
        return 'İptal Edildi';
      case ChargingStatus.inProgress:
        return 'Devam Ediyor';
    }
  }

  void _showInvoice(ChargingHistory history) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('E-Fatura'),
        content: Text(
          'E-fatura SMS ile ${history.date.day}/${history.date.month}/${history.date.year} tarihinde gönderilmiştir.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  void _repeatOrder(ChargingHistory history) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${history.package} tekrar sipariş veriliyor...'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
    );
  }
}

class ChargingHistory {
  final String id;
  final DateTime date;
  final String package;
  final String capacity;
  final int price;
  final String location;
  final String driverName;
  final String vehiclePlate;
  final ChargingStatus status;

  ChargingHistory({
    required this.id,
    required this.date,
    required this.package,
    required this.capacity,
    required this.price,
    required this.location,
    required this.driverName,
    required this.vehiclePlate,
    required this.status,
  });
}

enum ChargingStatus {
  completed,
  cancelled,
  inProgress,
}

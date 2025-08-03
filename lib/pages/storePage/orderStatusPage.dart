import 'package:flutter/material.dart';
import 'package:testing/models/product.dart';
import 'package:testing/pages/storePage/orderDetailStatusPage.dart';
import 'package:testing/models/OrderItem.dart';
import 'package:testing/utils/DateFormatter.dart';

class OrderStatusPage extends StatefulWidget {
  const OrderStatusPage({super.key});

  @override
  State<OrderStatusPage> createState() => _OrderStatusPageState();
}

class _OrderStatusPageState extends State<OrderStatusPage> {
  String _selectedSort = 'Terbaru';
  String _selectedFilter = 'Semua';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock data untuk pesanan
  List<OrderItem> _orders = [
    OrderItem(
      id: '001',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Konfirmasi Pembayaran',
      orderDate: DateTime.now().subtract(Duration(hours: 2)),
      customerName: 'Muhammad Fairuz Zaki',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '002',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Pengemasan',
      orderDate: DateTime.now().subtract(Duration(hours: 5)),
      customerName: 'Ahmad Rizki',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '003',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Dikirim',
      orderDate: DateTime.now().subtract(Duration(days: 1)),
      customerName: 'Siti Nurhaliza',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '004',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime.now().subtract(Duration(days: 2)),
      customerName: 'Budi Santoso',
      paymentMethod: 'Dana',
    ),
  ];

  List<OrderItem> get _filteredOrders {
    List<OrderItem> filtered = _orders;

    // Filter berdasarkan pencarian
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((order) =>
          order.productName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.id.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    // Filter berdasarkan status
    if (_selectedFilter != 'Semua') {
      filtered = filtered.where((order) => order.status == _selectedFilter).toList();
    }

    // Sort berdasarkan tanggal
    if (_selectedSort == 'Terbaru') {
      filtered.sort((a, b) => b.orderDate.compareTo(a.orderDate));
    } else {
      filtered.sort((a, b) => a.orderDate.compareTo(b.orderDate));
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Konfirmasi Pembayaran':
        return Colors.red;
      case 'Pengemasan':
        return Colors.orange;
      case 'Dikirim':
        return const Color(0xFFB8860B);
      case 'Diterima':
        return const Color(0xFF007B29);
      default:
        return Colors.grey;
    }
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Urutkan',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: const Text('Terbaru'),
                leading: Radio<String>(
                  value: 'Terbaru',
                  groupValue: _selectedSort,
                  onChanged: (value) {
                    setState(() {
                      _selectedSort = value!;
                    });
                    Navigator.pop(context);
                  },
                  activeColor: const Color(0xFF007B29),
                ),
              ),
              ListTile(
                title: const Text('Terlama'),
                leading: Radio<String>(
                  value: 'Terlama',
                  groupValue: _selectedSort,
                  onChanged: (value) {
                    setState(() {
                      _selectedSort = value!;
                    });
                    Navigator.pop(context);
                  },
                  activeColor: const Color(0xFF007B29),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Status Pesanan',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar dan Filter
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Cari',
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: _showSortBottomSheet,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF007B29),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter Chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Semua'),
                  _buildFilterChip('Konfirmasi Pembayaran'),
                  _buildFilterChip('Pengemasan'),
                  _buildFilterChip('Dikirim'),
                  _buildFilterChip('Diterima'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Order List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredOrders.length,
              itemBuilder: (context, index) {
                final order = _filteredOrders[index];
                return _buildOrderCard(order);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 12,
          ),
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedFilter = label;
          });
        },
        backgroundColor: Colors.grey[200],
        selectedColor: const Color(0xFF007B29),
        checkmarkColor: Colors.white,
      ),
    );
  }

  Widget _buildOrderCard(OrderItem order) {
    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OrderDetailStatusPage(order: order),
          ),
        );
        
        // Refresh halaman jika ada perubahan status
        if (result == true) {
          setState(() {
            // State akan di-refresh otomatis
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      order.productImage,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Icon(Icons.image, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.productName,
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rp. ${order.price}',
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 14,
                          color: Color(0xFF007B29),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${order.quantity}',
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormatter.formatRelativeTime(order.orderDate),
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order.status),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
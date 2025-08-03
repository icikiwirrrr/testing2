import 'package:flutter/material.dart';
import 'package:testing/models/OrderItem.dart';
import 'package:testing/utils/DateFormatter.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  String _selectedSort = 'Terbaru';
  String _selectedFilter = 'Semua';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock data untuk riwayat penjualan - semua status "Diterima" karena ini history
  List<OrderItem> _orderHistory = [
    OrderItem(
      id: '001',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 23, 14, 8),
      customerName: 'Muhammad Fairuz Zaki',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '002',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 22, 10, 30),
      customerName: 'Muhammad Fairuz Zaki',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '003',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 21, 16, 45),
      customerName: 'Muhammad Fairuz Zaki',
      paymentMethod: 'COD',
    ),
    OrderItem(
      id: '004',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 20, 9, 15),
      customerName: 'Ahmad Rizki',
      paymentMethod: 'QRIS',
    ),
    OrderItem(
      id: '005',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 19, 13, 20),
      customerName: 'Siti Nurhaliza',
      paymentMethod: 'Dana',
    ),
    OrderItem(
      id: '006',
      productName: 'Benih Tomat Bareto F1',
      productImage: 'assets/images/product1.jpg',
      price: 25000,
      quantity: 1,
      status: 'Diterima',
      orderDate: DateTime(2025, 7, 18, 11, 30),
      customerName: 'Budi Santoso',
      paymentMethod: 'COD',
    ),
  ];

  List<OrderItem> get _filteredOrders {
    List<OrderItem> filtered = _orderHistory;

    // Filter berdasarkan pencarian
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((order) =>
          order.productName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.customerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.id.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    // Filter berdasarkan metode pembayaran
    if (_selectedFilter != 'Semua') {
      filtered = filtered.where((order) => order.paymentMethod == _selectedFilter).toList();
    }

    // Sort berdasarkan tanggal
    if (_selectedSort == 'Terbaru') {
      filtered.sort((a, b) => b.orderDate.compareTo(a.orderDate));
    } else {
      filtered.sort((a, b) => a.orderDate.compareTo(b.orderDate));
    }

    return filtered;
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
          'Riwayat Penjualan',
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
          // Search Bar dan Sort Button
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

          // Filter Chips untuk Metode Pembayaran
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Semua'),
                  _buildFilterChip('COD'),
                  _buildFilterChip('Dana'),
                  _buildFilterChip('QRIS'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Order History List
          Expanded(
            child: _filteredOrders.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada riwayat penjualan',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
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
    return Container(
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
                      'Pembeli: ${order.customerName}',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Alamat: Perumahan Taman Gading, Tegal Besar, Kaliwates, Jember, Jawa Timur',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Metode Pembayaran: ${order.paymentMethod}',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Kuantitas: ${order.quantity}',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormatter.formatDateTime(order.orderDate),
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Rp. ${order.price}',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14,
                      color: Color(0xFF007B29),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF007B29),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Diterima',
                      style: TextStyle(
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
        ],
      ),
    );
  }
}
class OrderItem {
  final String id;
  final String productName;
  final String productImage;
  final int price;
  final int quantity;
  String status; // Tidak final agar bisa diubah
  final DateTime orderDate;
  final String customerName;
  final String paymentMethod;
  DateTime? statusUpdatedAt; // Timestamp kapan status terakhir diupdate

  OrderItem({
    required this.id,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    required this.status,
    required this.orderDate,
    required this.customerName,
    required this.paymentMethod,
    this.statusUpdatedAt,
  });

  // Method untuk update status dengan timestamp
  void updateStatus(String newStatus) {
    status = newStatus;
    statusUpdatedAt = DateTime.now();
  }

  // Method untuk cek apakah status pernah diupdate
  bool get hasStatusUpdate => statusUpdatedAt != null;
}
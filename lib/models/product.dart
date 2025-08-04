class Product {
  final String id;
  final String name;
  final String price;
  final String imageAsset;
  final String description; // Pastikan field ini ada
  final int stock;
  final int idJenisProduk;
  final int idStatusKetahanan;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.description,
    required this.stock,
    required this.idJenisProduk,
    required this.idStatusKetahanan,
  });
}
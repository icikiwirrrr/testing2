class Product {
  final String name;
  final String price;
  final String imageAsset;
  final String description;
  final int stock;
  final bool isHot;

  Product({
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.description,
    this.stock = 0,
    this.isHot = false,
  });

  get id => null;
}
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:testing/models/product.dart';
import 'package:testing/services/productService.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();

  List<Product> _products = [];
  String _searchQuery = '';
  String _sortType = '';

  List<Product> get filteredProducts {
    List<Product> filtered = _products;
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    if (_sortType == 'Harga Terendah') {
      filtered.sort((a, b) => double.parse(a.price).compareTo(double.parse(b.price)));
    } else if (_sortType == 'Harga Tertinggi') {
      filtered.sort((a, b) => double.parse(b.price).compareTo(double.parse(a.price)));
    }
    return filtered;
  }

  Future<void> fetchProducts() async {
    _products = await _productService.fetchProducts();
    notifyListeners();
  }

  Future<bool> addProduct({
    required String name,
    required double price,
    required int stock,
    required String description,
    required int idJenisProduk,
    required int idStatusKetahanan,
    required List<String> imagePaths,
    required int idUser,
  }) async {
    final isSuccess = await _productService.addProduct(
      name: name,
      price: price,
      stock: stock,
      description: description,
      idJenisProduk: idJenisProduk,
      idStatusKetahanan: idStatusKetahanan,
      imagePaths: imagePaths,
      idUser: idUser,
    );
    if (isSuccess) {
      await fetchProducts();
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> updateProduct({
    required int idProduk,
    required String name,
    required double price,
    required int stock,
    required String description,
    required int idJenisProduk,
    required int idStatusKetahanan,
    required List<String> imagePaths,
    required int idUser,
  }) async {
    final isSuccess = await _productService.updateProduct(
      idProduk: idProduk,
      name: name,
      price: price,
      stock: stock,
      description: description,
      idJenisProduk: idJenisProduk,
      idStatusKetahanan: idStatusKetahanan,
      imagePaths: imagePaths,
      idUser: idUser,
    );
    if (isSuccess) {
      await fetchProducts();
      notifyListeners();
    }
    return isSuccess;
  }

  Future<bool> deleteProduct(int idProduk) async {
    final isSuccess = await _productService.deleteProduct(idProduk);
    if (isSuccess) {
      await fetchProducts();
      notifyListeners();
    }
    return isSuccess;
  }

  Future<String?> uploadImageToCloudinary(File image) async {
    return await _productService.uploadImageToCloudinary(image);
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void sortProducts(String sortType) {
    _sortType = sortType;
    notifyListeners();
  }
}
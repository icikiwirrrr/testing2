import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:testing/config.dart';
import 'package:testing/models/product.dart';
import 'dart:io';

class ProductService {
  final String _baseUrl = ApiConfig.baseUrl;

  Future<List<Product>> fetchProducts() async {
    final url = Uri.parse('$_baseUrl/Product/dataProduct');
    try {
      final response = await http.get(
        url,
        headers: {'ngrok-skip-browser-warning': 'true'},
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data
            .map(
              (item) => Product(
                id: item['id_produk'].toString(),
                name: item['nama_produk'],
                price: item['harga'].toString(),
                imageAsset: item['gambar_produk'],
                description:
                    item['deskripsi'], // Ambil dari backend atau default
                stock: item['stok'],
                idJenisProduk: item['id_jenis_produk'],
                idStatusKetahanan: item['id_status_ketahanan'],
              ),
            )
            .toList();
      } else {
        throw Exception('Gagal mengambil data produk: ${response.body}');
      }
    } catch (e) {
      print('Error fetching products: $e');
      throw e;
    }
  }

  Future<String?> uploadImageToCloudinary(File image) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://api.cloudinary.com/v1_1/dy7g1bhxs/image/upload'),
      );
      request.fields['upload_preset'] = 'unsigned_upload';
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          image.path,
          contentType: MediaType('image', 'jpeg'),
        ),
      );

      final response = await request.send();
      if (response.statusCode == 200) {
        final responseData = await response.stream.bytesToString();
        return jsonDecode(responseData)['secure_url'];
      } else {
        throw Exception('Gagal mengunggah gambar ke Cloudinary');
      }
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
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
    final url = Uri.parse('$_baseUrl/Product/createProduct');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'id_user': idUser,
          'nama_produk': name,
          'gambar_produk': imagePaths.isNotEmpty ? imagePaths[0] : '',
          'harga': price,
          'stok': stock,
          'deskripsi': description, // Tambahkan description
          'timestamp': DateTime.now().toIso8601String(),
          'id_jenis_produk': idJenisProduk,
          'id_status_ketahanan': idStatusKetahanan,
        }),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Gagal menambahkan produk: ${response.body}');
      }
    } catch (e) {
      print('Error adding product: $e');
      throw e;
    }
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
    final url = Uri.parse('$_baseUrl/Product/updateProduct/$idProduk');
    try {
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'id_produk': idProduk,
          'id_user': idUser,
          'nama_produk': name,
          'gambar_produk': imagePaths.isNotEmpty ? imagePaths[0] : '',
          'harga': price,
          'stok': stock,
          'deskripsi': description, // Tambahkan description
          'timestamp': DateTime.now().toIso8601String(),
          'id_jenis_produk': idJenisProduk,
          'id_status_ketahanan': idStatusKetahanan,
        }),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Gagal memperbarui produk: ${response.body}');
      }
    } catch (e) {
      print('Error updating product: $e');
      throw e;
    }
  }

  Future<bool> deleteProduct(int idProduk) async {
    final url = Uri.parse('$_baseUrl/Product/deleteProduct/$idProduk');
    try {
      final response = await http.delete(url);

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Gagal menghapus produk: ${response.body}');
      }
    } catch (e) {
      print('Error deleting product: $e');
      throw e;
    }
  }
}

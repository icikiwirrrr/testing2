import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:testing/models/product.dart';
import 'package:testing/pages/productPage/widgets/dropdownWidget.dart';
import 'package:testing/pages/productPage/widgets/formField.dart';
import 'package:testing/pages/productPage/widgets/imagePickerDialog.dart';
import 'package:testing/pages/productPage/widgets/imageSection.dart';
import 'package:testing/providers/productProvider.dart';
import 'dart:io';

class EditProductPage extends StatefulWidget {
  final Product product;

  const EditProductPage({Key? key, required this.product}) : super(key: key);

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _descriptionController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  List<dynamic> _selectedImages = []; // Mendukung File dan String (URL)
  String? _selectedProductType;
  String? _selectedDurabilityType;

  final List<String> _productTypes = [
    'Hasil Panen',
    'Olahan Kebun',
    'Bibit & Benih',
    'Bibit & Pakan Hewan',
    'Pupuk',
    'Perlengkapan',
    'Peralatan IoT',
    'Paket Kebun',
  ];

  final List<String> _durabilityTypes = [
    'Tahan Lama',
    'Tidak Tahan Lama',
    'Pecah Belah',
  ];

  final Map<String, int> _productTypeMap = {
    'Hasil Panen': 1,
    'Olahan Kebun': 2,
    'Bibit & Benih': 3,
    'Bibit & Pakan Hewan': 4,
    'Pupuk': 5,
    'Perlengkapan': 6,
    'Peralatan IoT': 7,
    'Paket Kebun': 8,
  };

  final Map<String, int> _durabilityTypeMap = {
    'Tahan Lama': 1,
    'Tidak Tahan Lama': 2,
    'Pecah Belah': 3,
  };

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.product.name;
    _priceController.text = widget.product.price;
    _stockController.text = widget.product.stock.toString();
    _descriptionController.text = widget.product.description;

    // Inisialisasi dropdown dengan aman
    try {
      final selectedProductTypeKey = _productTypeMap.entries
          .firstWhere((entry) => entry.value == widget.product.idJenisProduk,
              orElse: () => _productTypeMap.entries.first)
          .key;
      _selectedProductType = selectedProductTypeKey;

      final selectedDurabilityTypeKey = _durabilityTypeMap.entries
          .firstWhere((entry) => entry.value == widget.product.idStatusKetahanan,
              orElse: () => _durabilityTypeMap.entries.first)
          .key;
      _selectedDurabilityType = selectedDurabilityTypeKey;
    } catch (e) {
      print('Error initializing dropdowns: $e');
      _selectedProductType = _productTypes.first;
      _selectedDurabilityType = _durabilityTypes.first;
    }

    // Inisialisasi gambar
    if (widget.product.imageAsset.isNotEmpty) {
      _selectedImages.add(widget.product.imageAsset);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    if (_selectedImages.length >= 3) {
      _showSnackBar('Maksimal 3 gambar yang dapat dipilih');
      return;
    }

    final result = await showDialog<ImageSource>(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => const ImagePickerDialog(),
    );

    if (result != null) {
      await _pickImageFromSource(result);
    }
  }

  Future<void> _pickImageFromSource(ImageSource source) async {
    try {
      print('Mencoba mengambil gambar dari: ${source == ImageSource.camera ? "Kamera" : "Galeri"}');

      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
        requestFullMetadata: false,
      );

      if (image != null) {
        print('Gambar berhasil dipilih: ${image.path}');
        final File imageFile = File(image.path);

        if (await imageFile.exists()) {
          final int fileSize = await imageFile.length();
          print('Ukuran file: $fileSize bytes');

          if (fileSize > 0) {
            setState(() {
              _selectedImages.add(imageFile);
            });
            _showSnackBar('Gambar berhasil dipilih (${_selectedImages.length}/3)');
          } else {
            _showSnackBar('File gambar kosong atau rusak');
          }
        } else {
          _showSnackBar('File gambar tidak ditemukan');
        }
      } else {
        print('User membatalkan pemilihan gambar');
      }
    } on PlatformException catch (e) {
      print('PlatformException: ${e.code} - ${e.message}');
      String errorMessage = 'Gagal memilih gambar';

      switch (e.code) {
        case 'camera_access_denied':
        case 'camera_access_restricted':
          _showPermissionDialog('Izin Kamera Diperlukan',
              'Aplikasi memerlukan izin kamera. Buka Pengaturan > Aplikasi > Testing > Izin dan aktifkan Camera.');
          return;
        case 'photo_access_denied':
        case 'photo_access_restricted':
          _showPermissionDialog('Izin Galeri Diperlukan',
              'Aplikasi memerlukan izin galeri. Buka Pengaturan > Aplikasi > Testing > Izin dan aktifkan Photos/Storage.');
          return;
        case 'invalid_image':
          errorMessage = 'Format gambar tidak valid atau file rusak';
          break;
        default:
          errorMessage = 'Error: ${e.message ?? e.code}';
      }

      _showSnackBar(errorMessage);
    } catch (e) {
      print('Error umum: $e');
      _showSnackBar('Terjadi kesalahan: $e');
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
    _showSnackBar('Gambar dihapus (${_selectedImages.length}/3)');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF4CAF50),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showPermissionDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Nanti'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Optionally, add code to open app settings (e.g., using `app_settings` package)
            },
            child: const Text('Buka Pengaturan'),
          ),
        ],
      ),
    );
  }

  Future<void> _updateProduct() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedImages.isEmpty) {
        _showSnackBar('Pilih minimal 1 gambar produk');
        return;
      }

      if (_selectedProductType == null) {
        _showSnackBar('Pilih jenis produk');
        return;
      }

      if (_selectedDurabilityType == null) {
        _showSnackBar('Pilih jenis ketahanan');
        return;
      }

      try {
        List<String> imagePaths = [];
        for (var image in _selectedImages) {
          if (image is String) {
            imagePaths.add(image); // Gunakan URL yang sudah ada
          } else if (image is File) {
            final imageUrl = await Provider.of<ProductProvider>(context, listen: false)
                .uploadImageToCloudinary(image);
            if (imageUrl == null) {
              _showSnackBar('Gagal mengunggah gambar ke Cloudinary');
              return;
            }
            imagePaths.add(imageUrl);
          }
        }

        if (imagePaths.isEmpty) {
          _showSnackBar('Tidak ada gambar yang valid untuk disimpan');
          return;
        }

        await Provider.of<ProductProvider>(context, listen: false).updateProduct(
          idProduk: int.parse(widget.product.id),
          name: _nameController.text,
          price: double.tryParse(_priceController.text) ?? 0.0,
          stock: int.tryParse(_stockController.text) ?? 0,
          description: _descriptionController.text,
          idJenisProduk: _productTypeMap[_selectedProductType!] ?? 1,
          idStatusKetahanan: _durabilityTypeMap[_selectedDurabilityType!] ?? 1,
          imagePaths: imagePaths,
          idUser: 1, // Ganti dengan ID pengguna dari autentikasi
        );

        _showSnackBar('Produk berhasil diperbarui');
        Navigator.pop(context);
      } catch (e) {
        print('Error updating product: $e');
        _showSnackBar('Gagal memperbarui produk: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      systemStatusBarContrastEnforced: false,
    ));

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Produk',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Nama Produk'),
              const SizedBox(height: 8),
              CustomFormField(
                controller: _nameController,
                hintText: 'Masukkan nama produk',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama produk tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Gambar Produk (Minimal 1, Maksimal 3)'),
              const SizedBox(height: 8),
              ImageSectionWidget(
                selectedImages: _selectedImages,
                onAddImage: _pickImage,
                onRemoveImage: _removeImage,
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Harga'),
              const SizedBox(height: 8),
              CustomFormField(
                controller: _priceController,
                hintText: 'Masukkan harga produk',
                keyboardType: TextInputType.number,
                prefixText: 'Rp ',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harga tidak boleh kosong';
                  }
                  if (double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Masukkan harga yang valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Stok'),
              const SizedBox(height: 8),
              CustomFormField(
                controller: _stockController,
                hintText: 'Masukkan jumlah stok',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Stok tidak boleh kosong';
                  }
                  if (int.tryParse(value) == null || int.parse(value) < 0) {
                    return 'Masukkan stok yang valid';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Jenis Produk'),
              const SizedBox(height: 8),
              CustomDropdown(
                value: _selectedProductType,
                items: _productTypes,
                hintText: 'Pilih jenis produk',
                onChanged: (value) {
                  setState(() {
                    _selectedProductType = value;
                  });
                },
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Jenis Ketahanan'),
              const SizedBox(height: 8),
              CustomDropdown(
                value: _selectedDurabilityType,
                items: _durabilityTypes,
                hintText: 'Pilih jenis ketahanan',
                onChanged: (value) {
                  setState(() {
                    _selectedDurabilityType = value;
                  });
                },
              ),

              const SizedBox(height: 24),

              _buildSectionTitle('Deskripsi'),
              const SizedBox(height: 8),
              CustomFormField(
                controller: _descriptionController,
                hintText: 'Masukkan deskripsi produk',
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Deskripsi tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _updateProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF212121),
      ),
    );
  }
}
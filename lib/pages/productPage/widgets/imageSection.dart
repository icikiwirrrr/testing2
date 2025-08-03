import 'package:flutter/material.dart';
import 'dart:io';

class ImageSectionWidget extends StatelessWidget {
  final List<File> selectedImages;
  final VoidCallback onAddImage;
  final Function(int index) onRemoveImage;

  const ImageSectionWidget({
    Key? key,
    required this.selectedImages,
    required this.onAddImage,
    required this.onRemoveImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Selected Images Preview
            if (selectedImages.isNotEmpty)
              Container(
                height: 100,
                margin: const EdgeInsets.only(bottom: 16),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: selectedImages.length,
                  itemBuilder: (context, index) {
                    return _ImagePreviewItem(
                      image: selectedImages[index],
                      onRemove: () => onRemoveImage(index),
                    );
                  },
                ),
              ),
            
            // Add Image Button
            _AddImageButton(
              selectedImagesCount: selectedImages.length,
              onTap: onAddImage,
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePreviewItem extends StatelessWidget {
  final File image;
  final VoidCallback onRemove;

  const _ImagePreviewItem({
    required this.image,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1,
        ),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              image,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddImageButton extends StatelessWidget {
  final int selectedImagesCount;
  final VoidCallback onTap;

  const _AddImageButton({
    required this.selectedImagesCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 120,
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFF4CAF50),
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_photo_alternate,
                color: Color(0xFF4CAF50),
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              selectedImagesCount == 0 
                  ? 'Tambah Gambar Produk'
                  : 'Tambah Gambar Lainnya',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF4CAF50),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$selectedImagesCount/3 gambar dipilih',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 10,
                color: Color(0xFF757575),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
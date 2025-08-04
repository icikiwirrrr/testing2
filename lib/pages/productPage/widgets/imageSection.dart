import 'package:flutter/material.dart';
import 'dart:io';

class ImageSectionWidget extends StatelessWidget {
  final List<dynamic> selectedImages; // Mendukung File dan String (URL)
  final VoidCallback onAddImage;
  final Function(int) onRemoveImage;

  const ImageSectionWidget({
    Key? key,
    required this.selectedImages,
    required this.onAddImage,
    required this.onRemoveImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: selectedImages.length + 1,
            itemBuilder: (context, index) {
              if (index == selectedImages.length) {
                return GestureDetector(
                  onTap: selectedImages.length < 3 ? onAddImage : null,
                  child: Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: selectedImages.length < 3 ? Colors.grey[200] : Colors.grey[400],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.add_photo_alternate,
                      color: selectedImages.length < 3 ? Colors.grey : Colors.grey[600],
                      size: 40,
                    ),
                  ),
                );
              }
              return Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: selectedImages[index] is File
                          ? Image.file(
                              selectedImages[index] as File,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.error, color: Colors.red),
                            )
                          : Image.network(
                              selectedImages[index] as String,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.error, color: Colors.red),
                            ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 12,
                    child: GestureDetector(
                      onTap: () => onRemoveImage(index),
                      child: Container(
                        padding: const EdgeInsets.all(2),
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
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tambahkan hingga ${3 - selectedImages.length} gambar lagi',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
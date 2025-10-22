import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';
import 'package:photo_paint/core/utils/navigation_helper.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key, required this.image});

  final ImageEntity image;

  @override
  Widget build(BuildContext context) {
    final bytes = base64Decode(image.imageData);

    return GestureDetector(
      onTap: () {
        openEditImageScreen(context, image);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.memory(bytes, fit: BoxFit.cover),
      ),
    );
  }
}

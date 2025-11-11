import 'dart:io';

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';

class TImagePickBox extends StatelessWidget {
  final VoidCallback ? onTap;
  final File? image;
  final String? label;
  final double? height;
  final double? width;
  final double?imageHeight;
  final double?imageWidth;
  final BoxFit? imagefit;
  const TImagePickBox({
    super.key, this.onTap, this.image, this.label, this.height=120, this.width, this.imageHeight, this.imageWidth, this.imagefit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: image == null
            ? EdgeInsets.symmetric(horizontal: 16)
            : EdgeInsets.symmetric(horizontal: 0),
        height: height,
        width: width,
        decoration: BoxDecoration(
          border: Border.all(color: TColors.darkGrey, width: 0.7),
          borderRadius: BorderRadius.circular(10),
          color: TColors.grey.withOpacity(0.2),
        ),
        child: image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  image!,
                  fit: imagefit,
                  height: imageHeight,
                  width: imageWidth,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Iconsax.document_upload,
                      size: 24, color: Colors.grey.shade600),
                  SizedBox(height: 8),
                  Text(
                    label??"",
                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                     fontSize: 12,
                    color: TColors.textSecondary,
                    height: 1.4,
                   ),
                  ),
                ],
              ),
      ),
    );
  }
}
